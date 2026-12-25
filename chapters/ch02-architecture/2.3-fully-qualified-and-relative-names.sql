-- Mastering Databricks Unity Catalog | Chapter 2: Unity Catalog Architecture and Core Components | 2.3 The Three-Level Namespace | Fully Qualified and Relative Names

SELECT order_id, amount
FROM sales_prod.orders.order_lines
WHERE order_date >= '2026-01-01';
