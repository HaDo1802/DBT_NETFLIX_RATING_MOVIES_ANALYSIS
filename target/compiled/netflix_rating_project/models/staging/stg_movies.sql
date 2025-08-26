select
  movieId::int        as movie_id,
  title,
  genres              as genres_raw
from NETFLIX.RAW.RAW_MOVIES