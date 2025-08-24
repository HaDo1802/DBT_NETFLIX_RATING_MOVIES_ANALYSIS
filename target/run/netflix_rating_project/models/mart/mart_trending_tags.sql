
  
    

create or replace transient table NETFLIX.MART.mart_trending_tags
    
    
    
    as (

with t as (
  select lower(tag) as tag_norm, date_trunc('year', tagged_at) as yr
  from NETFLIX.STAGING.stg_tags
),
agg as (
  select tag_norm, yr, count(*) as uses
  from t
  group by 1,2
),
yr2 as (
  select tag_norm,
         max_by(yr, yr) as latest_year,          -- pick most recent year present
         max(yr) as max_yr
  from agg group by 1
),
wide as (
  select
    a.tag_norm,
    a.yr as yr_curr,
    a.uses as uses_curr,
    b.uses as uses_prev
  from agg a
  left join agg b
    on a.tag_norm = b.tag_norm
   and a.yr = dateadd(year, 1, b.yr)
)
select
  tag_norm,
  yr_curr as year,
  uses_curr,
  uses_prev,
  round(100.0 * (uses_curr - coalesce(uses_prev,0)) / nullif(coalesce(uses_prev,0),0), 1) as pct_growth
from wide
qualify row_number() over (partition by yr_curr order by pct_growth desc nulls last, uses_curr desc) <= 25
order by yr_curr desc, pct_growth desc nulls last, uses_curr desc
    )
;


  