
  
    

create or replace transient table NETFLIX.INTERMEDIATE.int_genre_bridge
    
    
    
    as (

with m as (select movie_id, genres_raw from NETFLIX.STAGING.stg_movies)
select
  movie_id,
  trim(value::string) as genre
from m, lateral flatten(input => split(genres_raw,'|'))
where genre is not null and genre <> '(no genres listed)'
    )
;


  