
  create view "northwind_dbt"."dbt_reporting"."rpt_sales_by_category__dbt_tmp"
    
    
  as (
    SELECT c.category_name, COUNT(DISTINCT f.order_id) AS order_count, SUM(f.quantity) AS total_quantity, ROUND(SUM(f.total_amount), 2) AS total_revenue FROM "northwind_dbt"."dbt_gold"."fact_orders" f JOIN "northwind_dbt"."dbt_gold"."dim_products" p ON f.product_id = p.product_id JOIN "northwind_dbt"."dbt_gold"."dim_categories" c ON p.category_id = c.category_id GROUP BY c.category_name ORDER BY total_revenue DESC
  );