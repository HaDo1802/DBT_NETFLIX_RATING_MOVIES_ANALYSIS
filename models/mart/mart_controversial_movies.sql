{{ config( tags=['marts','quality','variance']) }}

select
  movie_id,
  title,
  count_ratings,
  avg_rating,
  stdev_rating,
  round(stdev_rating * ln(count_ratings + 1), 3) as controversy_score
from {{ ref('int_movie_activity') }}
where count_ratings >= 500
order by controversy_score desc
limit 200
