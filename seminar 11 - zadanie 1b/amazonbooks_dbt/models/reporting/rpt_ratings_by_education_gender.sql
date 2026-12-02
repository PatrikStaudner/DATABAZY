SELECT
    u.education_level,
    u.gender,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.user_id
GROUP BY u.education_level, u.gender
ORDER BY u.education_level, u.gender