SELECT
    b.publisher,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
WHERE b.publisher <> 'Unknown'
GROUP BY b.publisher
ORDER BY rating_count DESC
LIMIT 10