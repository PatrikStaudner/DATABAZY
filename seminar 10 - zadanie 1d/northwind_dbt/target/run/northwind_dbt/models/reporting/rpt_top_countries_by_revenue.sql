
  create view "northwind_dbt"."dbt_reporting"."rpt_top_countries_by_revenue__dbt_tmp"
    
    
  as (
    SELECT cu.country, COUNT(DISTINCT f.order_id) AS order_count, ROUND(SUM(f.total_amount), 2) AS total_revenue FROM "northwind_dbt"."dbt_gold"."fact_orders" f JOIN "northwind_dbt"."dbt_gold"."dim_customers" cu ON f.customer_id = cu.customer_id GROUP BY cu.country ORDER BY total_revenue DESC LIMIT 10
  );