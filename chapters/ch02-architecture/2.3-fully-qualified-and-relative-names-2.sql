-- Mastering Databricks Unity Catalog | Chapter 2: Unity Catalog Architecture and Core Components | 2.3 The Three-Level Namespace | Fully Qualified and Relative Names

USE CATALOG sales_prod;
USE SCHEMA orders;

SELECT * FROM order_lines;   -- resolves to sales_prod.orders.order_lines
