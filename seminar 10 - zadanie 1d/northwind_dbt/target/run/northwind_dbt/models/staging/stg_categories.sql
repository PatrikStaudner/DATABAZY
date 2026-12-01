
  create view "northwind_dbt"."dbt_silver"."stg_categories__dbt_tmp"
    
    
  as (
    SELECT categoryid AS category_id, TRIM(categoryname) AS category_name, TRIM(description) AS description FROM "northwind_dbt"."bronze"."categories"
  );