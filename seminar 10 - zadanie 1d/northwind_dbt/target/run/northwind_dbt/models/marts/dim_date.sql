
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_date__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT CAST(TO_CHAR(order_date, 'YYYYMMDD') AS INT) AS date_id, order_date, EXTRACT(YEAR FROM order_date)::INT AS year, EXTRACT(QUARTER FROM order_date)::INT AS quarter, EXTRACT(MONTH FROM order_date)::INT AS month, TO_CHAR(order_date, 'YYYY-MM') AS year_month, EXTRACT(DAY FROM order_date)::INT AS day FROM "northwind_dbt"."dbt_silver"."stg_orders" WHERE order_date IS NOT NULL
  );
  