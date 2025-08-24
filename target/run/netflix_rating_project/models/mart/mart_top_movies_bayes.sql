
  
    

create or replace transient table NETFLIX.MART.mart_top_movies_bayes
    
    
    
    as (


select
  movie_id,
  title,
  n_ratings,
  avg_rating,
  round(-- Stabilizes average ratings with a global prior (m) and weight (bayes_c)
((n_ratings * avg_rating) + (60 * 3)) / (n_ratings + 60), 3) as bayes_score
from NETFLIX.INTERMEDIATE.int_movie_activity
where n_ratings >= 50
order by bayes_score desc, n_ratings desc
    )
;


  