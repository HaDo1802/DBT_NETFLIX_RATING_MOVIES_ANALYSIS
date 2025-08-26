
  
    

create or replace transient table NETFLIX.MART.mart_genre_scorecard
    
    
    
    as (

with
agg_genre_stats as (
  select
    g.genre,
    count(*)            as count_genre_ratings,
    count(distinct r.movie_id) as count_movies,
    avg(r.rating)       as avg_genre_rating
  from NETFLIX.INTERMEDIATE.int_genre_bridge as g
  join NETFLIX.STAGING.stg_ratings as r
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
    )
;


  