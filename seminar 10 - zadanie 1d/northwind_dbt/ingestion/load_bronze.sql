CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.orderdetails;
DROP TABLE IF EXISTS bronze.orders;
DROP TABLE IF EXISTS bronze.products;
DROP TABLE IF EXISTS bronze.categories;
DROP TABLE IF EXISTS bronze.suppliers;
DROP TABLE IF EXISTS bronze.customers;
DROP TABLE IF EXISTS bronze.employees;
DROP TABLE IF EXISTS bronze.shippers;

CREATE TABLE bronze.categories (
    categoryid INT,
    categoryname TEXT,
    description TEXT
);

CREATE TABLE bronze.customers (
    customerid INT,
    customername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT
);

CREATE TABLE bronze.employees (
    employeeid INT,
    lastname TEXT,
    firstname TEXT,
    birthdate TIMESTAMP,
    photo TEXT,
    notes TEXT
);

CREATE TABLE bronze.shippers (
    shipperid INT,
    shippername TEXT,
    phone TEXT
);

CREATE TABLE bronze.suppliers (
    supplierid INT,
    suppliername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT,
    phone TEXT
);

CREATE TABLE bronze.products (
    productid INT,
    productname TEXT,
    supplierid INT,
    categoryid INT,
    unit TEXT,
    price TEXT
);

CREATE TABLE bronze.orders (
    orderid INT,
    customerid INT,
    employeeid INT,
    orderdate TIMESTAMP,
    shipperid INT
);

CREATE TABLE bronze.orderdetails (
    orderdetailid INT,
    orderid INT,
    productid INT,
    quantity INT
);

\copy bronze.categories FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/categories.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.customers FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.employees FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/employees.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.shippers FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/shippers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.suppliers FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/suppliers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.products FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.orders FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/orders.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.orderdetails FROM 'C:/Users/Asus/Desktop/databazy/DATABAZY/seminar 10 - zadanie 1d/northwind_dbt/data/orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');