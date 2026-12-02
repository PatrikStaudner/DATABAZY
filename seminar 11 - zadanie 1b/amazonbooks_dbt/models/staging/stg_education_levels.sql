SELECT
    TRIM(education_id)::INT AS education_id,
    TRIM(name) AS education_name
FROM {{ source('bronze', 'education_levels') }}
WHERE NULLIF(TRIM(education_id), '') IS NOT NULL