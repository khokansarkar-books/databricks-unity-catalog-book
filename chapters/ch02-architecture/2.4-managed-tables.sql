-- Mastering Databricks Unity Catalog | Chapter 2: Unity Catalog Architecture and Core Components | 2.4 Managed Tables, External Tables, Views, and Volumes | Managed Tables

CREATE TABLE sales_prod.orders.order_lines (
  order_id   BIGINT,
  product_id STRING,
  amount     DECIMAL(12,2),
  order_date DATE
);
