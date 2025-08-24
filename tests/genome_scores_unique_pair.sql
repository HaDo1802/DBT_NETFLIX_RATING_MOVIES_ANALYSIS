-- Enforce composite uniqueness of (movie_id, tag_id)
with d as (
  select movie_id, tag_id, count(*) as cnt
  from {{ ref('stg_genome_scores') }}
  group by 1,2
)
select * from d where cnt > 1
