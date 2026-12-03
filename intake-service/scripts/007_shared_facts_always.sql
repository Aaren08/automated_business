-- 007: placeholder facts are no longer dropped when the batch also has shared_terms payloads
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
  union all
  select 1, coalesce(nullif(x->>'group',''),'shared'), x->>'key', to_jsonb(x->>'value'), x->>'value', nullif(x->>'unit',''),
         x->>'raw_text', r.source_document_id, x->>'raw_text', null::numeric, true, (o.ord - 1)::int,
         lower(coalesce(nullif(x->>'group',''),'shared') || '|' || (x->>'key'))
    from public.rb_latest_runs(p_batch_id) r
   cross join lateral jsonb_array_elements(coalesce(r.extracted_payload->'shared_facts','[]'::jsonb)) with ordinality as o(x, ord)
   where r.extracted_payload->>'doc_role' = 'shared_terms'
$fn$;
