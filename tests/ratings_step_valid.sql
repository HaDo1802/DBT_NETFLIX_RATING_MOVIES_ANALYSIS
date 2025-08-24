-- Fail rows where rating is not in 0.5 increments
select *
from {{ ref('stg_ratings') }}
where mod(rating * 2, 1) <> 0;
