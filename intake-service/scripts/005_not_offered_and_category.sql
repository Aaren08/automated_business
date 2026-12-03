-- 005: price-list "not offered" cells and category from the section line

-- a price entry flagged conditions.not_offered (set by the n8n Parse step for empty/0 cells) is treated like a zero:
-- stored with NULL amount, flagged for review, and its variant marked unavailable
create or replace function public.ai_price_is_zero(pr jsonb)
returns boolean
language sql
immutable
as $fn$
  select (coalesce(nullif(pr->>'amount','')::numeric, -1) = 0 and coalesce(pr->>'kind','') not in ('surcharge','service'))
      or coalesce(pr->'conditions'->>'not_offered','') = 'true'
$fn$;

-- existing rows: a size price without an amount is "not offered"
update public.product_price_entries e
   set conditions = coalesce(e.conditions,'{}'::jsonb) || '{"not_offered":true}'::jsonb, needs_review = true, updated_at = now()
 where e.amount is null and e.price_kind = 'size_price' and coalesce(e.conditions->>'not_offered','') <> 'true';

update public.product_variants v
   set is_available = false, updated_at = now()
  from public.product_price_entries e
 where e.variant_id = v.id and e.amount is null and e.price_kind = 'size_price' and v.is_available;

-- category / product_type from the product_line fact where the model left them empty
update public.products p
   set category = btrim(replace(f.value_text, '*', '')),
       product_type = coalesce(nullif(p.product_type,''), btrim(replace(f.value_text, '*', ''))),
       updated_at = now()
  from public.product_facts f
 where f.product_id = p.id and f.fact_key = 'product_line' and f.natural_key not like 'batch:%'
   and coalesce(p.category,'') = '' and nullif(btrim(replace(f.value_text, '*', '')), '') is not null;
