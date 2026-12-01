
  create view "northwind_dbt"."dbt_reporting"."rpt_sales_by_month__dbt_tmp"
    
    
  as (
    SELECT d.year_month, COUNT(DISTINCT f.order_id) AS order_count, ROUND(SUM(f.total_amount), 2) AS total_revenue FROM "northwind_dbt"."dbt_gold"."fact_orders" f JOIN "northwind_dbt"."dbt_gold"."dim_date" d ON f.date_id = d.date_id GROUP BY d.year_month ORDER BY d.year_month
  );