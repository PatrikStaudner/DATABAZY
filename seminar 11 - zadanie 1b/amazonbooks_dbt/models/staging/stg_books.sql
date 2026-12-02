SELECT DISTINCT ON (TRIM(isbn))
    TRIM(isbn) AS isbn,
    TRIM(title) AS title,
    COALESCE(NULLIF(TRIM(author), ''), 'Unknown') AS author,
    CASE
        WHEN TRIM(release_year) ~ '^\d+$'
             AND TRIM(release_year)::INT BETWEEN 1450 AND 2026
        THEN TRIM(release_year)::INT
        ELSE NULL
    END AS release_year,
    COALESCE(NULLIF(TRIM(publisher), ''), 'Unknown') AS publisher
FROM {{ source('bronze', 'books') }}
WHERE NULLIF(TRIM(isbn), '') IS NOT NULL
ORDER BY TRIM(isbn), _loaded_at DESC