{{ config(tags=['marts','genres','quality']) }}

with gb as (select * from {{ ref('int_genre_bridge') }}),
r  as (select movie_id, rating from {{ ref('stg_ratings') }}),
agg as (
  select
    g.genre,
    count(*)            as count_ratings,
    count(distinct r.movie_id) as count_movies,
    avg(r.rating)       as avg_rating
  from gb g
  join r  using (movie_id)
  group by 1
)
select
  genre,
  n_movies,
  n_ratings,
  round(avg_rating,3) as avg_rating
from agg
where genre is not null
order by avg_rating desc, n_ratings desc