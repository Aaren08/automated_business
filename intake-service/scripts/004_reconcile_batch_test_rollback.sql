do $t$
declare d text; n text; pair text[]; old_s text; new_s text; b_pdf jsonb; b_info jsonb; a_pdf jsonb; a_info jsonb; a_pdf2 jsonb; r_wait jsonb; r1 jsonb; r2 jsonb; rep jsonb; s0 jsonb; s1 jsonb; s2 jsonb; s3 jsonb; s4 jsonb; pl_pdf jsonb; pl_info jsonb;
begin
pl_pdf := $j${"doc_role":"products","document_context":{"brand":"ALBERTA MATTRESS","price_valid_from":"January 2025","location":"Calgary","size_columns":["single/twin","double/full","Queen","king"]},"shared_facts":[],"products":[{"name":"5″ Foam Mattress","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"5″ Foam Mattress 105 135 175 265 n/a","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":105,"raw_text":"5″ Foam Mattress 105 135 175 265 n/a"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":135,"raw_text":"5″ Foam Mattress 105 135 175 265 n/a"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":175,"raw_text":"5″ Foam Mattress 105 135 175 265 n/a"},{"kind":"size_price","label":"king","variant":"king","amount":265,"raw_text":"5″ Foam Mattress 105 135 175 265 n/a"}],"facts":[{"group":"warranty","key":"warranty_years","value":"n/a"}]},{"name":"7″ bamboo Foam","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"7″ bamboo Foam 170 195 235 315 n/a","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":170,"raw_text":"7″ bamboo Foam 170 195 235 315 n/a"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":195,"raw_text":"7″ bamboo Foam 170 195 235 315 n/a"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":235,"raw_text":"7″ bamboo Foam 170 195 235 315 n/a"},{"kind":"size_price","label":"king","variant":"king","amount":315,"raw_text":"7″ bamboo Foam 170 195 235 315 n/a"}],"facts":[{"group":"warranty","key":"warranty_years","value":"n/a"}]},{"name":"10″ Smooth top Foam","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"10″ Smooth top Foam 185 235 270 365 n/a","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":185,"raw_text":"10″ Smooth top Foam 185 235 270 365 n/a"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":235,"raw_text":"10″ Smooth top Foam 185 235 270 365 n/a"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":270,"raw_text":"10″ Smooth top Foam 185 235 270 365 n/a"},{"kind":"size_price","label":"king","variant":"king","amount":365,"raw_text":"10″ Smooth top Foam 185 235 270 365 n/a"}],"facts":[{"group":"warranty","key":"warranty_years","value":"n/a"}]},{"name":"7″ Ex Firm mattress","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"7″ Ex Firm mattress 220 290 350 370 5 year","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":220,"raw_text":"7″ Ex Firm mattress 220 290 350 370 5 year"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":290,"raw_text":"7″ Ex Firm mattress 220 290 350 370 5 year"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":350,"raw_text":"7″ Ex Firm mattress 220 290 350 370 5 year"},{"kind":"size_price","label":"king","variant":"king","amount":370,"raw_text":"7″ Ex Firm mattress 220 290 350 370 5 year"}],"facts":[{"group":"warranty","key":"warranty_years","value":"5 year"}]},{"name":"10″ double sided (Rock and Rose)","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"10″ double sided (Rock and Rose) 0 0 510 610 5 year","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":null,"raw_text":"10″ double sided (Rock and Rose) 0 0 510 610 5 year","needs_review":true},{"kind":"size_price","label":"double/full","variant":"double/full","amount":null,"raw_text":"10″ double sided (Rock and Rose) 0 0 510 610 5 year","needs_review":true},{"kind":"size_price","label":"Queen","variant":"Queen","amount":510,"raw_text":"10″ double sided (Rock and Rose) 0 0 510 610 5 year"},{"kind":"size_price","label":"king","variant":"king","amount":610,"raw_text":"10″ double sided (Rock and Rose) 0 0 510 610 5 year"}],"facts":[{"group":"warranty","key":"warranty_years","value":"5 year"}]},{"name":"9.5″ Orthopedic spring","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"9.5″ Orthopedic spring 195 210 230 320 1 year","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":195,"raw_text":"9.5″ Orthopedic spring 195 210 230 320 1 year"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":210,"raw_text":"9.5″ Orthopedic spring 195 210 230 320 1 year"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":230,"raw_text":"9.5″ Orthopedic spring 195 210 230 320 1 year"},{"kind":"size_price","label":"king","variant":"king","amount":320,"raw_text":"9.5″ Orthopedic spring 195 210 230 320 1 year"}],"facts":[{"group":"warranty","key":"warranty_years","value":"1 year"}]},{"name":"10″ Slumberplus (euro top)","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"10″ Slumberplus (euro top) 210 250 280 390 2 year","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":210,"raw_text":"10″ Slumberplus (euro top) 210 250 280 390 2 year"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":250,"raw_text":"10″ Slumberplus (euro top) 210 250 280 390 2 year"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":280,"raw_text":"10″ Slumberplus (euro top) 210 250 280 390 2 year"},{"kind":"size_price","label":"king","variant":"king","amount":390,"raw_text":"10″ Slumberplus (euro top) 210 250 280 390 2 year"}],"facts":[{"group":"warranty","key":"warranty_years","value":"2 year"}]},{"name":"12″ Slumberplus (euro top)","identity_source":"explicit_title","confidence":0.9,"source_excerpt":"12″ Slumberplus (euro top) 280 340 410 490 5 year","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":280,"raw_text":"12″ Slumberplus (euro top) 280 340 410 490 5 year"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":340,"raw_text":"12″ Slumberplus (euro top) 280 340 410 490 5 year"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":410,"raw_text":"12″ Slumberplus (euro top) 280 340 410 490 5 year"},{"kind":"size_price","label":"king","variant":"king","amount":490,"raw_text":"12″ Slumberplus (euro top) 280 340 410 490 5 year"}],"facts":[{"group":"warranty","key":"warranty_years","value":"5 year"}]},{"name":"6″ box spring","confidence":0.9,"identity_source":"explicit_title","source_excerpt":"6″ box spring 110 130 145 0 n/a","variants":[{"name":"single/twin"},{"name":"double/full"},{"name":"Queen"},{"name":"king"},{"name":"split single/twin"},{"name":"split double/full"}],"prices":[{"kind":"size_price","label":"single/twin","variant":"single/twin","amount":110,"raw_text":"6″ box spring 110 130 145 0 n/a"},{"kind":"size_price","label":"double/full","variant":"double/full","amount":130,"raw_text":"6″ box spring 110 130 145 0 n/a"},{"kind":"size_price","label":"Queen","variant":"Queen","amount":145,"raw_text":"6″ box spring 110 130 145 0 n/a"},{"kind":"size_price","label":"king","variant":"king","amount":null,"raw_text":"6″ box spring 110 130 145 0 n/a","needs_review":true},{"kind":"size_price","label":"single/twin","variant":"split single/twin","amount":180,"raw_text":"6″ box spring split 180 190 n/a"},{"kind":"size_price","label":"double/full","variant":"split double/full","amount":190,"raw_text":"6″ box spring split 180 190 n/a"}],"facts":[{"group":"warranty","key":"warranty_years","value":"n/a"}]}],"fulfilment_terms":[],"unclassified_content":[],"warnings":["merged product family \"6″ box spring\" from: 6″ box spring + 6″ box spring split"],"delivery_areas_parsed":0,"overall_confidence":0.9,"chunks_total":1,"chunks_failed":0}$j$::jsonb;
pl_info := $j${"doc_role":"shared_terms","document_context":{},"shared_facts":[{"group":"positioning","key":"positioning","value":"Premium quality with fast delivery","raw_text":"Positioning | Premium quality with fast delivery"},{"group":"size","key":"size_availability","value":"Single, Double, King, Super King","raw_text":"Size Availability | Single, Double, King, Super King"},{"group":"dimensions","key":"dimensions_available","value":"3ft, 4ft, 5ft, 6ft","raw_text":"Dimensions Available | 3ft, 4ft, 5ft, 6ft"},{"group":"pricing","key":"pricing_note","value":"Advertised prices are based on a 5-inch Single Mattress. Prices vary according to mattress size.","raw_text":"Advertised prices are based on a 5-inch Single Mattress."}],"products":[],"fulfilment_terms":[{"term_type":"delivery","label":"delivery","areas":[{"name":"Calgary"},{"name":"Airdrie"},{"name":"Okotoks"}],"charges":[{"area":"Calgary","amount":0,"raw":"Free"},{"area":"Airdrie","amount":20,"raw":"$20"},{"area":"Okotoks","amount":30,"raw":"$30"}],"raw_terms":"Calgary|Free; Airdrie|$20; Okotoks|$30","payment_methods":[]},{"term_type":"payment","label":"payment","payment_methods":[{"method":"Cash on Delivery","raw":"Payment Method | Cash on Delivery"}],"raw_terms":"Payment Method | Cash on Delivery","areas":[],"charges":[]}],"unclassified_content":[],"warnings":["chunk 1/1 model=sim tokens=1"],"delivery_areas_parsed":0,"overall_confidence":0.85,"chunks_total":1,"chunks_failed":0}$j$::jsonb;
create or replace function public.ai_price_is_zero(pr jsonb)
returns boolean
language sql
immutable
as $fn$
  select coalesce(nullif(pr->>'amount','')::numeric, -1) = 0
     and coalesce(pr->>'kind','') not in ('surcharge','service')
$fn$;
select pg_get_functiondef('public.apply_ai_extraction(uuid,jsonb,numeric,numeric)'::regprocedure) into d;
if position('ai_price_is_zero' in d) = 0 then
  n := d;
  foreach pair slice 1 in array array[
    array['nullif(pr->>''amount'','''')::numeric, coalesce(pr->>''currency'',''GBP'')',
          'case when ai_price_is_zero(pr) then null else nullif(pr->>''amount'','''')::numeric end, coalesce(pr->>''currency'', nullif(p_payload->''document_context''->>''currency'',''''))'],
    array['coalesce((pr->>''needs_review'')::boolean,false) or v_conf < p_min_confidence,',
          '(coalesce((pr->>''needs_review'')::boolean,false) or v_conf < p_min_confidence or ai_price_is_zero(pr)),'],
    array[' or v_conf < p_min_confidence then n_cflag := n_cflag + 1;',
          ' or v_conf < p_min_confidence or ai_price_is_zero(pr) then n_cflag := n_cflag + 1;'],
    array['n_price := n_price + 1;',
          'if ai_price_is_zero(pr) and vid is not null then update product_variants set is_available = false where id = vid; end if; n_price := n_price + 1;'],
    array['delete from product_facts e where e.natural_key is not null',
          'delete from product_facts e where e.natural_key is not null and e.natural_key not like ''batch:%'''],
    array['delete from product_fulfilment_terms e where e.natural_key is not null',
          'delete from product_fulfilment_terms e where e.natural_key is not null and e.natural_key not like ''batch:%'''],
    array['select x as l, ord from regexp_split_to_table(doc.raw_content, E''\n'') with ordinality as s(x, ord) loop',
          'select x as l, ord, lead(x) over (order by ord) as nxt from regexp_split_to_table(doc.raw_content, E''\n'') with ordinality as s(x, ord) loop'],
    array['if length(ai_norm(l_rec.l)) < 3 or ',
          'if length(ai_norm(l_rec.l)) < 3 or (coalesce(p_payload->>''doc_role'','''') = ''shared_terms'' and (l_rec.l ~ ''^\s*#{1,6}\s'' or l_rec.nxt ~ ''^\s*\|[\s:|-]+\|\s*$'')) or '],
    array['elsif n_prod = 0 then v_status := ''partial'';',
          'elsif n_prod = 0 and coalesce(p_payload->>''doc_role'','''') = ''shared_terms'' then v_status := ''succeeded''; warns := warns || to_jsonb(''shared terms only: this document has no products, its terms apply to the whole batch''::text); elsif n_prod = 0 then v_status := ''partial'';']
  ] loop
    old_s := pair[1]; new_s := pair[2];
    if (length(n) - length(replace(n, old_s, ''))) / length(old_s) <> 1 then
      raise exception 'patch anchor not found exactly once: %', old_s;
    end if;
    n := replace(n, old_s, new_s);
  end loop;
  execute n;
end if;
create or replace function pg_temp.snap() returns jsonb language sql as $s$
  select jsonb_build_object(
    'terms_total',(select count(*) from product_fulfilment_terms),
    'terms_batch',(select count(*) from product_fulfilment_terms where natural_key like 'batch:%'),
    'facts_total',(select count(*) from product_facts),
    'facts_batch',(select count(*) from product_facts where natural_key like 'batch:%'),
    'prices_total',(select count(*) from product_price_entries),
    'prices_null',(select count(*) from product_price_entries where amount is null),
    'prices_zero',(select count(*) from product_price_entries where amount = 0),
    'products_active',(select count(*) from products where is_active),
    'variants_unavailable',(select count(*) from product_variants where is_available = false))
$s$;
s0 := pg_temp.snap();
update public.product_variants v
   set is_available = false, updated_at = now()
  from public.product_price_entries e
 where e.variant_id = v.id and e.amount = 0
   and coalesce(e.price_kind,'') not in ('surcharge','service');
update public.product_price_entries e
   set amount = null, needs_review = true,
       conditions = coalesce(e.conditions,'{}'::jsonb) || '{"not_offered":true}'::jsonb,
       updated_at = now()
 where e.amount = 0 and coalesce(e.price_kind,'') not in ('surcharge','service');
create or replace function public.rb_latest_runs(p_batch_id uuid)
returns setof public.product_extraction_runs
language sql stable
as $fn$
  select x.* from (
    select distinct on (r.source_document_id) r.*
      from product_extraction_runs r
      join product_source_documents d on d.id = r.source_document_id
     where d.batch_id = p_batch_id and r.extractor_name = 'llm'
       and r.status in ('succeeded','needs_review','partial')
     order by r.source_document_id, r.completed_at desc nulls last, r.created_at desc
  ) x
$fn$;

create or replace function public.rb_shared_terms(p_batch_id uuid, p_ph uuid[])
returns table(src int, term_type text, areas jsonb, schedules jsonb, charges jsonb, payment_methods jsonb,
              conditions jsonb, raw_terms text, source_document_id uuid, natural_key text)
language sql stable
as $fn$
  select 0, ft.term_type, ft.areas, ft.schedules, ft.charges, ft.payment_methods, ft.conditions, ft.raw_terms,
         ft.source_document_id, coalesce(ft.natural_key, ft.term_type)
    from product_fulfilment_terms ft
   where ft.product_id = any(p_ph)
     and not exists (select 1 from public.rb_latest_runs(p_batch_id) r2
                      cross join lateral jsonb_array_elements(coalesce(r2.extracted_payload->'fulfilment_terms','[]'::jsonb)) x2
                      where r2.extracted_payload->>'doc_role' = 'shared_terms'
                        and coalesce(nullif(x2->>'term_type',''),'delivery') = ft.term_type)
  union all
  select 1, coalesce(nullif(x->>'term_type',''),'delivery'), coalesce(x->'areas','[]'::jsonb), coalesce(x->'schedules','{}'::jsonb),
         coalesce(x->'charges','[]'::jsonb), coalesce(x->'payment_methods','[]'::jsonb), coalesce(x->'conditions','{}'::jsonb),
         x->>'raw_terms', r.source_document_id,
         lower(coalesce(nullif(x->>'term_type',''),'delivery') || '|' || coalesce(x->>'label',''))
    from public.rb_latest_runs(p_batch_id) r
   cross join lateral jsonb_array_elements(coalesce(r.extracted_payload->'fulfilment_terms','[]'::jsonb)) x
   where r.extracted_payload->>'doc_role' = 'shared_terms'
$fn$;

create or replace function public.rb_shared_facts(p_batch_id uuid, p_ph uuid[])
returns table(src int, fact_group text, fact_key text, fact_value jsonb, value_text text, unit text, raw_text text,
              source_document_id uuid, source_excerpt text, confidence numeric, needs_review boolean, ordinal int,
              natural_key text)
language sql stable
as $fn$
  select 0, pf.fact_group, pf.fact_key, pf.fact_value, pf.value_text, pf.unit, pf.raw_text, pf.source_document_id,
         pf.source_excerpt, pf.confidence, pf.needs_review, pf.ordinal::int,
         coalesce(pf.natural_key, lower(coalesce(pf.fact_group,'') || '|' || pf.fact_key))
    from product_facts pf
   where pf.product_id = any(p_ph)
     and not exists (select 1 from public.rb_latest_runs(p_batch_id) r2 where r2.extracted_payload->>'doc_role' = 'shared_terms')
  union all
  select 1, coalesce(nullif(x->>'group',''),'shared'), x->>'key', to_jsonb(x->>'value'), x->>'value', nullif(x->>'unit',''),
         x->>'raw_text', r.source_document_id, x->>'raw_text', null::numeric, true, (o.ord - 1)::int,
         lower(coalesce(nullif(x->>'group',''),'shared') || '|' || (x->>'key'))
    from public.rb_latest_runs(p_batch_id) r
   cross join lateral jsonb_array_elements(coalesce(r.extracted_payload->'shared_facts','[]'::jsonb)) with ordinality as o(x, ord)
   where r.extracted_payload->>'doc_role' = 'shared_terms'
$fn$;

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

  -- 2. real products vs legacy placeholders (inferred identity, no prices of their own)
  select coalesce(array_agg(p.id), '{}') into v_real from products p
   where p.batch_id = p_batch_id and p.is_active and p.review_status <> 'superseded'
     and coalesce(p.structured_data->>'identity_inferred','false') <> 'true';
  select coalesce(array_agg(p.id), '{}') into v_ph from products p
   where p.batch_id = p_batch_id
     and coalesce(p.structured_data->>'identity_inferred','false') = 'true'
     and not exists (select 1 from product_price_entries e where e.product_id = p.id);
  if cardinality(v_real) = 0 then
    return jsonb_build_object('status','no_real_products','placeholders',cardinality(v_ph));
  end if;

  -- 3. brand: document_context.brand of the latest runs, else the catalog line "BRAND NAME <x>"; only where empty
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

  -- 6. legacy: pricing notes left in unclassified_content (only when no shared 'pricing' fact exists)
  for nt in
    select distinct r.source_document_id as sd, x->>'text' as txt
      from public.rb_latest_runs(p_batch_id) r
     cross join lateral jsonb_array_elements(coalesce(r.unclassified_content,'[]'::jsonb)) x
     where x->>'type' = 'pricing_note' and nullif(btrim(x->>'text'), '') is not null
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

  -- 8. retire legacy placeholder products (superseded, never deleted)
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
b_pdf := public.begin_ai_extraction('527574ff-f36a-474c-8714-4a6ab3d2fdb9', 'sim-model', 'v9');
a_pdf := public.apply_ai_extraction((b_pdf->>'run_id')::uuid, pl_pdf, 0.60, 0.85);
b_info := public.begin_ai_extraction('de4299d1-a1c6-41ac-89cb-ea78885d70e1', 'sim-model', 'v9');
a_info := public.apply_ai_extraction((b_info->>'run_id')::uuid, pl_info, 0.60, 0.85);
s1 := pg_temp.snap();
update product_extraction_runs set status = 'running' where id = (b_info->>'run_id')::uuid;
r_wait := public.reconcile_batch('f997fad1-f7f2-4ec8-afc6-a7ac58385daf', 'v9');
update product_extraction_runs set status = a_info->>'status' where id = (b_info->>'run_id')::uuid;
insert into product_facts (product_id, fact_group, fact_key, fact_value, natural_key) select id, 'pricing', 'stale', '"x"'::jsonb, 'batch:pricing|stale' from products where supplier_product_name = '5″ Foam Mattress';
r1 := public.reconcile_batch('f997fad1-f7f2-4ec8-afc6-a7ac58385daf', 'v9');
s2 := pg_temp.snap();
r2 := public.reconcile_batch('f997fad1-f7f2-4ec8-afc6-a7ac58385daf', 'v9');
s3 := pg_temp.snap();
a_pdf2 := public.apply_ai_extraction((b_pdf->>'run_id')::uuid, pl_pdf, 0.60, 0.85);
s4 := pg_temp.snap();
rep := jsonb_build_object(
  'apply_pdf', a_pdf - 'warnings' - 'unclassified', 'apply_info', a_info - 'unclassified',
  'r_wait', r_wait, 'r1', r1, 'r2', r2, 'apply_pdf_again_status', a_pdf2->>'status',
  's0_before', s0, 's1_after_apply', s1, 's2_after_reconcile', s2, 's3_after_2nd', s3, 's4_after_reapply_pdf', s4,
  'sample_5in_foam_terms', (select jsonb_agg(jsonb_build_object('type', ft.term_type, 'nk', ft.natural_key, 'areas', ft.areas, 'charges', ft.charges, 'pay', ft.payment_methods))
                              from product_fulfilment_terms ft join products p on p.id = ft.product_id where p.supplier_product_name = '5″ Foam Mattress'),
  'sample_5in_foam_facts', (select jsonb_agg(f.natural_key || ' = ' || coalesce(f.value_text,'') || ' review=' || f.needs_review)
                              from product_facts f join products p on p.id = f.product_id where p.supplier_product_name = '5″ Foam Mattress' and f.natural_key like 'batch:%'),
  'brands', (select jsonb_agg(distinct brand) from products where batch_id = 'f997fad1-f7f2-4ec8-afc6-a7ac58385daf'),
  'placeholder', (select jsonb_build_object('review', review_status, 'active', is_active) from products where supplier_product_name = 'Alberta Mattress'),
  'not_offered_rows', (select jsonb_agg(jsonb_build_object('p', p.supplier_product_name, 'l', e.price_label, 'rev', e.needs_review, 'available', v.is_available))
                         from product_price_entries e join products p on p.id = e.product_id left join product_variants v on v.id = e.variant_id where e.amount is null),
  'currencies', (select jsonb_agg(distinct currency_code) from product_price_entries),
  'info_v9_run', (select jsonb_build_object('status', status, 'warnings', warnings) from product_extraction_runs where id = (b_info->>'run_id')::uuid));
raise exception 'ROLLBACK_REPORT %', rep::text;
end $t$;
