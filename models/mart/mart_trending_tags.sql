{{ config(tags=['marts','tags','trends']) }}

with truncated_year as (
  select lower(tag) as tag_norm, date_trunc('year', tagged_at) as truncted_year
  from {{ ref('stg_tags') }}
),
agg_tags as (
  select tag_norm, truncted_year, count(*) as count_uses
  from truncated_year
  group by 1,2
),
truncted_year2 as (
  select tag_norm,
         max_by(truncted_year, truncted_year) as latest_year,          -- pick most recent year present
         max(truncted_year) as max_truncted_year
  from agg_tags group by 1
),
wide as (
  select
    a.tag_norm,
    a.truncted_year as truncted_year_curr,
    a.count_uses as count_uses_curr,
    b.count_uses as count_uses_prev
  from agg_tags a
  left join agg_tags b
    on a.tag_norm = b.tag_norm
   and a.truncted_year = dateadd(year, 1, b.truncted_year)
)
select
  tag_norm,
  truncted_year_curr as year,
  count_uses_curr,
  count_uses_prev,
  round(100.0 * (count_uses_curr - coalesce(count_uses_prev,0)) / nullif(coalesce(count_uses_prev,0),0), 1) as pct_growth
from wide
qualify row_number() over (partition by truncted_year_curr order by pct_growth desc nulls last, count_uses_curr desc) <= 25
order by truncted_year_curr desc, pct_growth desc nulls last, count_uses_curr desc
