{{ config(indexes=[{'columns': ['user_id'], 'unique': True}]) }}

SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    CASE
        WHEN u.age < 26 THEN '18-25'
        WHEN u.age < 36 THEN '26-35'
        WHEN u.age < 46 THEN '36-45'
        WHEN u.age < 56 THEN '46-55'
        WHEN u.age < 66 THEN '56-65'
        ELSE '66+'
    END AS age_group,
    u.gender,
    COALESCE(o.occupation_name, 'Unknown') AS occupation,
    COALESCE(e.education_name, 'Unknown') AS education_level
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id