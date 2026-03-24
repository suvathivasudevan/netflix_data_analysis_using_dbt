{{ config(materialized='table') }}




WITH RAW_RATINGS AS (
    SELECT * FROM MOVIELENS.RAW.RAW_RATINGS
)
SELECT userid as user_id,
       movieId as movie_id,
       rating,
       to_timestamp_ltz(timestamp) as timestamp_rating
FROM RAW_RATINGS