{{config (materialized='table')}}

WITH fct_ratings AS (
    SELECT * FROM {{ ref('fct_ratings') }}
),
seed_movie_release_date AS (
    SELECT * FROM {{ ref('seed_movie_release_date') }}
)

SELECT 
f.*,
CASE 
    WHEN s.release_date IS NULL THEN 'UNKNOWN'
    ELSE 'KNOWN'
END AS movie_release_date
FROM fct_ratings f
LEFT JOIN seed_movie_release_date s
ON f.movie_id = s.movie_id