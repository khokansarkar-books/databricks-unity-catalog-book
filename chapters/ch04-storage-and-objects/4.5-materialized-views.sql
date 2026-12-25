-- Mastering Databricks Unity Catalog | Chapter 4: Storage Management and Data Objects | 4.5 Views and Materialized Views | Materialized Views

CREATE MATERIALIZED VIEW retail_prod.reporting.monthly_sales
  SCHEDULE EVERY 1 DAY
AS SELECT date_trunc('MONTH', order_date) AS month,
          SUM(amount) AS total_sales
   FROM retail_prod.sales.orders
   GROUP BY 1;

REFRESH MATERIALIZED VIEW retail_prod.reporting.monthly_sales;
