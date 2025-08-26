
  create or replace   view NETFLIX.STAGING.stg_movies
  
  
  
  
  as (
    select
  movieId::int        as movie_id,
  title,
  genres              as genres_raw
from NETFLIX.RAW.RAW_MOVIES
  );

