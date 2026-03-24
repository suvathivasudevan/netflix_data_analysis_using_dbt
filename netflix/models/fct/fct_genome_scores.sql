WITH src_genome_scores AS (
    SELECT * FROM {{ ref('src_genome_score') }}
)

SELECT 
    tag_id,
    movie_id,
    ROUND(relevance, 4) AS relevance
FROM src_genome_scores 
where relevance > 0