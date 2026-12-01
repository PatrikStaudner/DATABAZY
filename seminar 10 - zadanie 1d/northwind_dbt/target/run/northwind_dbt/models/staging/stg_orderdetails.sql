
  create view "northwind_dbt"."dbt_silver"."stg_orderdetails__dbt_tmp"
    
    
  as (
    SELECT orderdetailid AS order_detail_id, orderid AS order_id, productid AS product_id, quantity FROM "northwind_dbt"."bronze"."orderdetails"
  );