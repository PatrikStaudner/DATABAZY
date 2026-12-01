SELECT employee_id, first_name, last_name, full_name, birth_date FROM {{ ref('stg_employees') }}
