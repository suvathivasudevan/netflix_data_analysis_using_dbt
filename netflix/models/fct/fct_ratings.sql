{{ 
    config(
        materialized='incremental',
        on_schema_change='fail') 
}}

WITH src_ratings AS (
    SELECT * FROM {{ ref('src_ratings') }}
)
SELECT 
    user_id,
    movie_id,
    rating,
    timestamp_rating
FROM src_ratings
WHERE rating IS NOT NULL

{% if is_incremental() %}
    AND timestamp_rating > (SELECT MAX(timestamp_rating) FROM {{ this }})
{% endif %}