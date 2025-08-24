select
  movieId::int        as movie_id,
  title,
  genres              as genres_raw
from {{ source('raw','movies') }}