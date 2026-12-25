-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.5 Build Governed Medallion Pipelines | Step 7: Bronze and Silver

CREATE OR REFRESH STREAMING TABLE sales_prod.bronze.orders_raw
COMMENT 'Raw order files with ingestion metadata'
AS SELECT *, _metadata.file_path AS source_file,
          current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/sales_prod/bronze/landing/orders/',
                       format => 'json');

CREATE OR REFRESH STREAMING TABLE sales_prod.silver.orders (
  CONSTRAINT valid_order_id EXPECT (order_id IS NOT NULL) ON VIOLATION DROP ROW,
  CONSTRAINT positive_amount EXPECT (amount > 0) ON VIOLATION DROP ROW
)
COMMENT 'Validated orders, one row per order'
AS SELECT order_id, customer_id, store_id, region, product_id,
          supplier_id, CAST(amount AS DECIMAL(12,2)) AS amount,
          CAST(order_ts AS TIMESTAMP) AS order_ts
FROM STREAM sales_prod.bronze.orders_raw;
