-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.6 Streaming Tables and Materialized Views | Governing Pipeline Outputs

-- Silver: clean orders with expectations
CREATE OR REFRESH STREAMING TABLE retail_prod.silver.orders (
  CONSTRAINT valid_order_id EXPECT (order_id IS NOT NULL)
    ON VIOLATION DROP ROW,
  CONSTRAINT positive_amount EXPECT (amount > 0)
    ON VIOLATION DROP ROW
)
COMMENT 'Validated orders, one row per order.'
AS SELECT order_id, customer_id, store_id,
          CAST(amount AS DECIMAL(12,2)) AS amount,
          CAST(order_ts AS TIMESTAMP)  AS order_ts
FROM STREAM retail_prod.bronze.orders_raw;
