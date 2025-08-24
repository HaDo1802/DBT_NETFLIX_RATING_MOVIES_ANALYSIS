{{ config(materialized='table', tags=['marts','behavior','ratings']) }}

with r as (
  select user_id, movie_id, rating, rated_at,
         row_number() over (partition by user_id, movie_id order by rated_at asc)  as rn_first,
         row_number() over (partition by user_id, movie_id order by rated_at desc) as rn_last,
         count(*) over (partition by user_id, movie_id) as cnt
  from {{ ref('stg_ratings') }}
),
pairs as (
  select
    f.user_id, f.movie_id,
    f.rating as first_rating, l.rating as last_rating,
    l.rated_at as last_rated_at,
    cnt
  from r f join r l
    on f.user_id = l.user_id and f.movie_id = l.movie_id
   and f.rn_first = 1 and l.rn_last = 1
)
select
  count(*) as total_user_movie_pairs,
  sum(case when cnt > 1 then 1 else 0 end) as rerated_pairs,
  round(100.0 * sum(case when cnt > 1 then 1 else 0 end) / count(*), 2) as pct_rerated,
  round(avg(case when cnt > 1 then (last_rating - first_rating) end), 3) as avg_delta_if_rerated
from pairs
