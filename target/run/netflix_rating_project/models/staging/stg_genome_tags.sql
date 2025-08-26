
  create or replace   view NETFLIX.STAGING.stg_genome_tags
  
  
  
  
  as (
    select
  tagId::int as tag_id,
  tag
from NETFLIX.RAW.RAW_GENOME_TAGS
  );

