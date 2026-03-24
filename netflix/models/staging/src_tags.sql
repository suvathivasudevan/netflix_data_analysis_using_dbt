{{config(materialized='table')}}

WITH RAW_TAGS AS (
    SELECT * FROM MOVIELENS.RAW.RAW_TAGS
)
SELECT userid as user_id,
       movieId as movie_id,
       tag,
       to_timestamp_ltz(timestamp) as timestamp_rating
FROM RAW_TAGS