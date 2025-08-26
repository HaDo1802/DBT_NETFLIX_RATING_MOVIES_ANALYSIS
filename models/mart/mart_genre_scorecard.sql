{{ config(tags=['marts','genres','quality']) }}

with
agg_genre_stats as (
  select
    g.genre,
    count(*)            as count_genre_ratings,
    count(distinct r.movie_id) as count_movies,
    avg(r.rating)       as avg_genre_rating
  from {{ ref('int_genre_bridge') }} as g
  join {{ ref('stg_ratings') }} as r
  ON g.movie_id = r.movie_id
  group by 1
)
select
  genre,
  count_movies ,
  count_genre_ratings ,
  round(avg_genre_rating,3) as avg_genre_rating
from agg_genre_stats
where genre is not null
order by avg_genre_rating desc, count_genre_ratings desc