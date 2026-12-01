SELECT
    productid AS product_id,
    TRIM(productname) AS product_name,
    supplierid AS supplier_id,
    categoryid AS category_id,
    TRIM(unit) AS unit,
    CAST(REPLACE(TRIM(price), ',', '.') AS NUMERIC(10, 2)) AS price
FROM {{ source('bronze', 'products') }}