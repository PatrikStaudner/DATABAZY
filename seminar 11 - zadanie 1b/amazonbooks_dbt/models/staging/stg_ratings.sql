SELECT
    rating_id::INT AS rating_id,
    TRIM(isbn) AS isbn,
    TRIM(user_id)::INT AS user_id,
    TRIM(rating)::DOUBLE PRECISION AS rating,
    TRIM(rated_at)::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}
WHERE NULLIF(TRIM(isbn), '') IS NOT NULL
  AND NULLIF(TRIM(user_id), '') IS NOT NULL