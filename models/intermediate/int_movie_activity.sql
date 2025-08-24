{{ config(tags=['intermediate','kpi']) }}

with agg_ratings as (
  select
    movie_id,
    count(*)              as count_ratings,
    avg(rating)           as avg_rating,
    stddev_samp(rating)   as stdev_rating,
    max(rated_at)         as last_rated_at
  from {{ ref('stg_ratings') }}
  group by 1
)
select
  a.movie_id,
  m.title,
  a.count_ratings,
  round(a.avg_rating,3)  as avg_rating,
  round(a.stdev_rating,3) as stdev_rating,
  a.last_rated_at
from agg_ratings a
join {{ ref('stg_movies') }} m using (movie_id)
