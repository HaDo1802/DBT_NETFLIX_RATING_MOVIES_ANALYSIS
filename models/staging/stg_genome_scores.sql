select
  movieId::int as movie_id,
  tagId::int   as tag_id,
  relevance::float as relevance
from {{ source('raw','genome_scores') }}
