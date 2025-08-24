select
  tagId::int as tag_id,
  tag
from {{ source('raw','genome_tags') }}
