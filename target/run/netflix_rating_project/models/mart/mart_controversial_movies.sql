
  
    

create or replace transient table NETFLIX.MART.mart_controversial_movies
    
    
    
    as (

select
  movie_id,
  title,
  count_ratings,
  avg_rating,
  stdev_rating,
  round(stdev_rating * ln(count_ratings + 1), 3) as controversy_score
from NETFLIX.INTERMEDIATE.int_movie_activity
where count_ratings >= 500
order by controversy_score desc
limit 200
    )
;


  