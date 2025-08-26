
  create or replace   view NETFLIX.STAGING.stg_links
  
  
  
  
  as (
    select
  movieId::int                 as movie_id,
  try_to_number(imdbId)        as imdb_id,
  try_to_number(tmdbId)        as tmdb_id
from NETFLIX.RAW.RAW_LINKS
  );

