SELECT
    d.year,
    d.month,
    TO_CHAR(d.full_date, 'YYYY-MM') AS year_month,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY d.year, d.month, TO_CHAR(d.full_date, 'YYYY-MM')
ORDER BY d.year, d.month