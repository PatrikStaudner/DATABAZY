
  create view "northwind_dbt"."dbt_silver"."stg_employees__dbt_tmp"
    
    
  as (
    SELECT employeeid AS employee_id, TRIM(firstname) AS first_name, TRIM(lastname) AS last_name, TRIM(firstname) || ' ' || TRIM(lastname) AS full_name, CAST(birthdate AS DATE) AS birth_date, TRIM(photo) AS photo, TRIM(notes) AS notes FROM "northwind_dbt"."bronze"."employees"
  );