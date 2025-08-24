{{ config( tags=['intermediate','ratings']) }}

with r as (
  select
    user_id, movie_id, rating, rated_at,
    row_number() over (partition by user_id, movie_id order by rated_at desc) rn
  from {{ ref('stg_ratings') }}
)
select user_id, movie_id, rating, rated_at
from r
where rn = 1
