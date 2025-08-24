{{ config( tags=['intermediate','genres']) }}

with m as (select movie_id, genres_raw from {{ ref('stg_movies') }})
select
  movie_id,
  trim(value::string) as genre
from m, lateral flatten(input => split(genres_raw,'|'))
where genre is not null and genre <> '(no genres listed)'
