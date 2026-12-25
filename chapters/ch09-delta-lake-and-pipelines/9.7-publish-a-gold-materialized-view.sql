-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.7 End-to-End Pipeline Example | Step 4: Publish a Gold Materialized View

CREATE OR REFRESH MATERIALIZED VIEW retail_prod.gold.daily_store_sales
COMMENT 'Certified: daily sales by store. Owner: retail-engineers.'
AS SELECT store_id,
          DATE(order_ts)   AS order_date,
          COUNT(*)         AS order_count,
          SUM(amount)      AS total_sales
FROM retail_prod.silver.orders
GROUP BY store_id, DATE(order_ts);
