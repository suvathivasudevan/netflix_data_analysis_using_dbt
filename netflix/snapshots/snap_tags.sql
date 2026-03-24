{% snapshot snap_tags %}
{{
    config(
        target_schema='snapshots',
        unique_key=['user_id','movie_id','tag'],
        strategy='timestamp',
        updated_at='timestamp_rating',
        invalid_hard_deletes=true
    )
}}

SELECT
    user_id,
    movie_id,
    tag,
    CAST(timestamp_rating AS TIMESTAMP_NTZ) AS timestamp_rating
    
FROM {{ ref('src_tags') }}

{% endsnapshot %}