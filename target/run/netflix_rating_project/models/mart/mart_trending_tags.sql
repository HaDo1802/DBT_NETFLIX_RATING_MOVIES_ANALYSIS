
  
    

create or replace transient table NETFLIX.MART.mart_trending_tags
    
    
    
    as (

with truncated_year as (
  select lower(tag) as tag_norm, date_trunc('year', tagged_at) as truncated_year
  from NETFLIX.STAGING.stg_tags
),
agg_tags as (
  select tag_norm, truncated_year, count(*) as count_uses
  from truncated_year
  group by 1,2
),
lag_tags as (
  select
    a.tag_norm,
    a.truncated_year as truncated_year_curr,
    a.count_uses as count_uses_curr,
    b.count_uses as count_uses_prev
  from agg_tags a
  left join agg_tags b
    on a.tag_norm = b.tag_norm
   and a.truncated_year = dateadd(year, 1, b.truncated_year)
),
yoy_growth as (
select
  tag_norm,
  truncated_year_curr as year,
  count_uses_curr,
  count_uses_prev,
  round(100.0 * (count_uses_curr - coalesce(count_uses_prev,0)) / nullif(coalesce(count_uses_prev,0),0), 1) as pct_growth
from lag_tags
order by truncated_year_curr desc, pct_growth desc nulls last, count_uses_curr desc
)
select
  tag_norm,
  year,
  count_uses_curr,
  count_uses_prev,
  pct_growth
from yoy_growth
    )
;


  