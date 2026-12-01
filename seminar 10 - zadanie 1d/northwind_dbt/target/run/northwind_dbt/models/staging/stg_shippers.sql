
  create view "northwind_dbt"."dbt_silver"."stg_shippers__dbt_tmp"
    
    
  as (
    SELECT shipperid AS shipper_id, TRIM(shippername) AS shipper_name, TRIM(phone) AS phone FROM "northwind_dbt"."bronze"."shippers"
  );