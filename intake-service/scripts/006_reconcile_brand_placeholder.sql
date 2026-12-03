-- 006: reconcile_batch also treats a priceless product named like the brand as a placeholder
create or replace function public.reconcile_batch(p_batch_id uuid, p_prompt_version text default null, p_force boolean default false)
returns jsonb
language plpgsql
as $fn$
declare
  v_pending int;
  v_real uuid[];
  v_ph uuid[];
  v_brand text;
  v_cur text;
  v_cur_n int;
  v_term_types text[];
  v_charges jsonb;
  v_pay jsonb;
  v_sizes text;
  v_dims text;
  v_variants text;
  v_msg text;
  rp uuid;
  t record;
  f record;
  nt record;
  n_terms int := 0; n_facts int := 0; n_notes int := 0; n_brand int := 0; n_super int := 0; n_stale int := 0; n_stale2 int := 0;
  k_term text[] := '{}'; k_fact text[] := '{}';
begin
  perform pg_advisory_xact_lock(hashtext('reconcile_batch:' || p_batch_id::text));

  -- 1. wait until every source document of the batch has a finished AI run
  select count(*) into v_pending
    from product_source_documents d
   where d.batch_id = p_batch_id
     and not exists (select 1 from product_extraction_runs r
                      where r.source_document_id = d.id and r.extractor_name = 'llm'
                        and r.status in ('succeeded','needs_review','partial')
                        and (p_prompt_version is null or r.prompt_version = p_prompt_version));
  if v_pending > 0 and not p_force then
    return jsonb_build_object('status','waiting','pending_documents',v_pending);
  end if;

  -- 1b. brand (determined first: a priceless product named like the brand is the brand, not a product): document_context.brand of the latest runs, else the catalog line "BRAND NAME <x>"; only where empty
  select case when btrim(b) = upper(btrim(b)) then initcap(btrim(b)) else btrim(b) end into v_brand
    from (select r.extracted_payload->'document_context'->>'brand' as b, d.source_filename
            from public.rb_latest_runs(p_batch_id) r
            join product_source_documents d on d.id = r.source_document_id) q
   where nullif(btrim(q.b), '') is not null
   order by q.source_filename limit 1;
  if v_brand is null then
    select initcap(btrim(m[1])) into v_brand
      from product_source_documents d
     cross join lateral regexp_match(d.raw_content, '^[ \t]*brand[ \t]*name[ \t]*[:\-]?[ \t]*(.+?)[ \t]*\r?$', 'in') m
     where d.batch_id = p_batch_id
     order by d.source_filename
     limit 1;
  end if;
  -- 2. real products vs placeholders (inferred identity, or named like the brand, and no prices of their own)
  select coalesce(array_agg(p.id), '{}') into v_real from products p
   where p.batch_id = p_batch_id and p.is_active and p.review_status <> 'superseded'
     and coalesce(p.structured_data->>'identity_inferred','false') <> 'true'
     and not (v_brand is not null and lower(btrim(p.supplier_product_name)) = lower(btrim(v_brand))
              and not exists (select 1 from product_price_entries e where e.product_id = p.id));
  select coalesce(array_agg(p.id), '{}') into v_ph from products p
   where p.batch_id = p_batch_id
     and (coalesce(p.structured_data->>'identity_inferred','false') = 'true'
          or (v_brand is not null and lower(btrim(p.supplier_product_name)) = lower(btrim(v_brand))))
     and not exists (select 1 from product_price_entries e where e.product_id = p.id);
  if cardinality(v_real) = 0 then
    return jsonb_build_object('status','no_real_products','placeholders',cardinality(v_ph));
  end if;

  if v_brand is not null then
    update products set brand = v_brand, updated_at = now() where id = any(v_real) and brand is null;
    get diagnostics n_brand = row_count;
  end if;

  -- currency: from the batch's priced entries when they agree, else from document_context.currency, else unknown
  select min(e.currency_code), count(distinct e.currency_code) into v_cur, v_cur_n
    from product_price_entries e
   where e.product_id = any(v_real) and e.amount is not null and e.currency_code is not null;
  if v_cur_n = 0 then
    select upper(btrim(r.extracted_payload->'document_context'->>'currency')) into v_cur
      from public.rb_latest_runs(p_batch_id) r
     where nullif(btrim(r.extracted_payload->'document_context'->>'currency'), '') is not null
     order by r.created_at limit 1;
  elsif v_cur_n > 1 then
    v_cur := null;
  end if;

  select coalesce(array_agg(distinct s.term_type), '{}') into v_term_types from public.rb_shared_terms(p_batch_id, v_ph) s;

  -- 4. batch-level delivery / payment terms -> every real product (natural_key prefixed 'batch:')
  for t in select * from public.rb_shared_terms(p_batch_id, v_ph) order by src loop
    v_charges := coalesce(t.charges,'[]'::jsonb);
    if t.term_type = 'delivery' and jsonb_array_length(v_charges) = 0 and t.raw_terms is not null then
      select coalesce(jsonb_agg(z.c order by z.ord), '[]'::jsonb) into v_charges
        from (
          select s.ord,
                 jsonb_build_object(
                   'area', btrim(q.seg[1]),
                   'raw', btrim(q.seg[2]),
                   'amount', case when btrim(q.seg[2]) ~* '^free$' then 0
                                  when btrim(q.seg[2]) ~ '[0-9]' then nullif(regexp_replace(q.seg[2], '[^0-9.]', '', 'g'), '')::numeric end,
                   'currency', v_cur,
                   'currency_symbol', substring(q.seg[2] from '[£$€]')
                 ) as c
            from regexp_split_to_table(t.raw_terms, ';') with ordinality as s(x, ord)
           cross join lateral (select string_to_array(s.x, '|') as seg) q
           where array_length(q.seg, 1) = 2
        ) z;
    elsif jsonb_array_length(v_charges) > 0 and v_cur is not null then
      select coalesce(jsonb_agg(case when jsonb_typeof(c) = 'object' and not (c ? 'currency') then c || jsonb_build_object('currency', v_cur) else c end), '[]'::jsonb)
        into v_charges from jsonb_array_elements(v_charges) c;
    end if;
    v_pay := coalesce(t.payment_methods,'[]'::jsonb);
    if t.term_type = 'payment' and (jsonb_array_length(v_pay) = 0 or v_pay = '[{}]'::jsonb) and t.raw_terms is not null then
      v_pay := jsonb_build_array(jsonb_build_object(
                 'method', btrim(regexp_replace(t.raw_terms, '^[^|]*\|', '')), 'raw', t.raw_terms));
    end if;
    foreach rp in array v_real loop
      insert into product_fulfilment_terms (product_id, term_type, areas, schedules, charges,
                                            payment_methods, conditions, raw_terms, source_document_id, natural_key)
      values (rp, t.term_type, t.areas, t.schedules, v_charges, v_pay,
              coalesce(t.conditions,'{}'::jsonb) || jsonb_build_object('scope','batch','derived_by','reconcile_batch'),
              t.raw_terms, t.source_document_id, 'batch:' || t.natural_key)
      on conflict (product_id, natural_key) where natural_key is not null
        do update set areas = excluded.areas, schedules = excluded.schedules, charges = excluded.charges,
                      payment_methods = excluded.payment_methods, conditions = excluded.conditions,
                      raw_terms = excluded.raw_terms;
      n_terms := n_terms + 1;
    end loop;
    k_term := k_term || ('batch:' || t.natural_key);
  end loop;

  -- 5. batch-level facts (skipping groups already carried by a copied term) -> every real product
  for f in select * from public.rb_shared_facts(p_batch_id, v_ph) sf
            where coalesce(sf.fact_group,'') <> all(v_term_types) order by sf.src loop
    foreach rp in array v_real loop
      insert into product_facts (product_id, fact_group, fact_key, fact_value, value_text, unit, raw_text,
                                 source_document_id, source_excerpt, confidence, needs_review, ordinal, natural_key)
      values (rp, f.fact_group, f.fact_key, f.fact_value, f.value_text, f.unit, f.raw_text,
              f.source_document_id, f.source_excerpt, f.confidence, f.needs_review, f.ordinal,
              'batch:' || f.natural_key)
      on conflict (product_id, natural_key) where natural_key is not null
        do update set fact_value = excluded.fact_value, value_text = excluded.value_text,
                      raw_text = excluded.raw_text, needs_review = excluded.needs_review;
      n_facts := n_facts + 1;
    end loop;
    k_fact := k_fact || ('batch:' || f.natural_key);
  end loop;

  -- 6. pricing notes the model left in unclassified_content (a pricing_note, or an uncovered prose line that talks about prices); only when no shared 'pricing' fact exists
  for nt in
    select distinct r.source_document_id as sd, btrim(regexp_replace(replace(x->>'text', '*', ''), '^\s*[-*]\s*', '')) as txt
      from public.rb_latest_runs(p_batch_id) r
     cross join lateral jsonb_array_elements(coalesce(r.unclassified_content,'[]'::jsonb)) x
     where nullif(btrim(x->>'text'), '') is not null
       and (x->>'type' = 'pricing_note'
            or (x->>'type' = 'uncovered_source_line' and x->>'text' ~* '\mprices?\M'
                and x->>'text' !~ '^\s*(#|\|)'))
       and not exists (select 1 from public.rb_shared_facts(p_batch_id, v_ph) sf where sf.fact_group = 'pricing')
  loop
    foreach rp in array v_real loop
      insert into product_facts (product_id, fact_group, fact_key, fact_value, value_text, raw_text,
                                 source_document_id, source_excerpt, needs_review, ordinal, natural_key)
      values (rp, 'pricing', 'pricing_note', to_jsonb(nt.txt), nt.txt, nt.txt, nt.sd, nt.txt, true, 0,
              'batch:pricing|' || md5(nt.txt))
      on conflict (product_id, natural_key) where natural_key is not null
        do update set value_text = excluded.value_text, needs_review = true;
      n_notes := n_notes + 1;
    end loop;
    k_fact := k_fact || ('batch:pricing|' || md5(nt.txt));
  end loop;

  -- 7. size vocabulary: report, never auto-map
  select max(sf.value_text) filter (where sf.fact_key = 'size_availability'),
         max(sf.value_text) filter (where sf.fact_key = 'dimensions_available')
    into v_sizes, v_dims
    from public.rb_shared_facts(p_batch_id, v_ph) sf;
  select string_agg(distinct v.variant_name, ', ' order by v.variant_name) into v_variants
    from product_variants v where v.product_id = any(v_real);
  if v_sizes is not null and v_variants is not null then
    v_msg := 'reconcile_batch: info document lists sizes [' || v_sizes || ']'
             || coalesce(' / dimensions [' || v_dims || ']', '')
             || ' but catalog variants are [' || v_variants
             || ']; size names are not auto-mapped (the same name can mean a different width): review';
    update product_extraction_runs r
       set warnings = coalesce(r.warnings,'[]'::jsonb) || to_jsonb(v_msg)
     where r.source_document_id in (select distinct sf.source_document_id from public.rb_shared_facts(p_batch_id, v_ph) sf
                                     where sf.source_document_id is not null)
       and not coalesce(r.warnings,'[]'::jsonb) @> to_jsonb(v_msg);
  end if;

  -- 7b. drop derived rows that this run no longer produces (only rows created by reconcile_batch itself)
  delete from product_fulfilment_terms e
   where e.product_id = any(v_real) and e.natural_key like 'batch:%' and e.natural_key <> all(k_term);
  get diagnostics n_stale = row_count;
  delete from product_facts e
   where e.product_id = any(v_real) and e.natural_key like 'batch:%' and e.natural_key <> all(k_fact);
  get diagnostics n_stale2 = row_count;

  -- 8. retire placeholder products (superseded, never deleted)
  update products
     set is_active = false, review_status = 'superseded',
         structured_data = structured_data || jsonb_build_object('superseded_by','reconcile_batch'),
         updated_at = now()
   where id = any(v_ph) and review_status <> 'superseded';
  get diagnostics n_super = row_count;

  return jsonb_build_object('status','reconciled','real_products',cardinality(v_real),'legacy_placeholders',cardinality(v_ph),
                            'brand',v_brand,'brand_rows_set',n_brand,'currency_used',v_cur,
                            'terms_upserted',n_terms,'facts_upserted',n_facts,'legacy_pricing_notes',n_notes,
                            'placeholders_superseded',n_super,'stale_rows_removed',n_stale + n_stale2);
end
$fn$;
