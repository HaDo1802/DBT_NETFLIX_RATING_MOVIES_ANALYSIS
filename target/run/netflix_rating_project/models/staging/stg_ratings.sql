
  create or replace   view NETFLIX.STAGING.stg_ratings
  
  
  
  
  as (
    select
  USERID::int   as user_id,
  MOVIEID::int  as movie_id,
  RATING::float as rating,
  to_timestamp_tz(TS)::timestamp_ntz as rated_at,   -- parse 'Z' then drop TZ
  to_date(to_timestamp_tz(TS))        as rating_date
from NETFLIX.RAW.RAW_RATINGS
  );

