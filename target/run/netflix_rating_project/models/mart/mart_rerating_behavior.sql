
  
    

create or replace transient table NETFLIX.MART.mart_rerating_behavior
    
    
    
    as (

with lag_ratings as (
  select user_id, movie_id, rating, rated_at,
         row_number() over (partition by user_id, movie_id order by rated_at asc)  as rn_first,
         row_number() over (partition by user_id, movie_id order by rated_at desc) as rn_last,
         count(*) over (partition by user_id, movie_id) as cnt
  from NETFLIX.STAGING.stg_ratings
),
agg_pairs as (
  select
    t1.user_id, t1.movie_id,
    t1.rating as first_rating, t2.rating as last_rating,
    t2.rated_at as last_rated_at,
    t1.cnt
  from lag_ratings t1 join lag_ratings t2
    on t1.user_id = t2.user_id and t1.movie_id = t2.movie_id
   and t1.rn_first = 1 and t2.rn_last = 1
)
select
  count(*) as total_user_movie_pairs,
  sum(case when cnt > 1 then 1 else 0 end) as rerated_pairs,
  round(100.0 * sum(case when cnt > 1 then 1 else 0 end) / count(*), 2) as pct_rerated,
  round(avg(case when cnt > 1 then (last_rating - first_rating) end), 3) as avg_delta_if_rerated
from agg_pairs
    )
;


  