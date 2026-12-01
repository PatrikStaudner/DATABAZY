
  create view "northwind_dbt"."dbt_silver"."stg_orders__dbt_tmp"
    
    
  as (
    SELECT orderid AS order_id, customerid AS customer_id, employeeid AS employee_id, CAST(orderdate AS DATE) AS order_date, shipperid AS shipper_id FROM "northwind_dbt"."bronze"."orders"
  );