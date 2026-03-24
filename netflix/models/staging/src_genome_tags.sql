WITH genome_tags AS (
    SELECT * FROM MOVIELENS.RAW.RAW_GENOME_TAGS
)
SELECT tagid as tag_id,
       tag
FROM genome_tags
