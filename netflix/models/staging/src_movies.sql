WITH RAW_MOVIES AS (
    SELECT * FROM MOVIELENS.RAW.RAW_MOVIES
)
SELECT movieId as movie_id,
       title,
       genres
FROM RAW_MOVIES