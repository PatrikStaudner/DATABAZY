
  
    

  create  table "northwind_dbt"."dbt_gold"."fact_orders__dbt_tmp"
  
  
    as
  
  (
    SELECT od.order_detail_id, od.order_id, o.customer_id, o.employee_id, o.shipper_id, od.product_id, CAST(TO_CHAR(o.order_date, 'YYYYMMDD') AS INT) AS date_id, od.quantity, p.price AS unit_price, ROUND(od.quantity * p.price, 2) AS total_amount FROM "northwind_dbt"."dbt_silver"."stg_orderdetails" od JOIN "northwind_dbt"."dbt_silver"."stg_orders" o ON od.order_id = o.order_id JOIN "northwind_dbt"."dbt_silver"."stg_products" p ON od.product_id = p.product_id
  );
  