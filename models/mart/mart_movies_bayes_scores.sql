{{ config(tags=['marts','rankings','quality']) }}


select
  movie_id,
  title,
  count_ratings,
  avg_rating,
  round({{ bayesian_average('count_ratings','avg_rating',var('bayes_c',3),var('bayes_m',50)) }}) as bayes_score
from {{ ref('int_movie_activity') }}
where count_ratings >= 50
order by bayes_score desc, count_ratings desc
