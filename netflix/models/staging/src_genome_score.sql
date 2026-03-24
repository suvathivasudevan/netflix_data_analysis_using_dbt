WITH genome_scores AS (
    SELECT * FROM MOVIELENS.RAW.RAW_GENOME_SCORES
)
SELECT tagid as tag_id,
       movieId as movie_id,
       RELEVANCE
FROM genome_scores
