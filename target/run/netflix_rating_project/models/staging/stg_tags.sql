
  create or replace   view NETFLIX.STAGING.stg_tags
  
  
  
  
  as (
    select
  USERID::int   as user_id,
  MOVIEID::int  as movie_id,
  TAG,
  to_timestamp_tz(TS)::timestamp_ntz as tagged_at,
  to_date(to_timestamp_tz(TS))        as tag_date
from NETFLIX.RAW.RAW_TAGS
  );

