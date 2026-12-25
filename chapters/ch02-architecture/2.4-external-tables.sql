-- Mastering Databricks Unity Catalog | Chapter 2: Unity Catalog Architecture and Core Components | 2.4 Managed Tables, External Tables, Views, and Volumes | External Tables

CREATE TABLE sales_prod.raw.legacy_orders
LOCATION 's3://acme-data/legacy/orders/';
