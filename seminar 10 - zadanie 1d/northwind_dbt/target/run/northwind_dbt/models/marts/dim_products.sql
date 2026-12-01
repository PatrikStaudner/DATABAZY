
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_products__dbt_tmp"
  
  
    as
  
  (
    SELECT product_id, product_name, category_id, supplier_id, unit, price FROM "northwind_dbt"."dbt_silver"."stg_products"
  );
  