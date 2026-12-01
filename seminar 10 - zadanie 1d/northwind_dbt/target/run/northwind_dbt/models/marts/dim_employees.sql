
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_employees__dbt_tmp"
  
  
    as
  
  (
    SELECT employee_id, first_name, last_name, full_name, birth_date FROM "northwind_dbt"."dbt_silver"."stg_employees"
  );
  