{{ config(indexes=[{'columns': ['date_id'], 'unique': True}]) }}

SELECT DISTINCT
    TO_CHAR(rated_at::DATE, 'YYYYMMDD')::INT AS date_id,
    rated_at::DATE AS full_date,
    EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(QUARTER FROM rated_at)::INT AS quarter,
    EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week
FROM {{ ref('stg_ratings') }}
WHERE rated_at IS NOT NULL