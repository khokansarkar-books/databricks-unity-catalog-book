-- Mastering Databricks Unity Catalog | Chapter 4: Storage Management and Data Objects | 4.5 Views and Materialized Views | Views

CREATE VIEW retail_prod.reporting.daily_sales AS
SELECT order_date, SUM(amount) AS total_sales
FROM retail_prod.sales.orders
GROUP BY order_date;
