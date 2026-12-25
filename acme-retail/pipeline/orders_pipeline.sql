-- Acme Retail | Steps 7 and 8 (section 18.5): the governed medallion pipeline
--
-- Source file for the acme_retail_orders pipeline in ../databricks.yml.
-- You can also run each statement in a SQL editor on a serverless or Pro
-- SQL warehouse; each one then gets its own serverless pipeline.

-- Step 7: Bronze and Silver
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

-- Step 8: Gold and data products
CREATE OR REFRESH MATERIALIZED VIEW sales_prod.gold.daily_sales
COMMENT 'Daily sales by store, region, and product'
AS SELECT date(order_ts) AS sale_date, store_id, region, product_id,
          supplier_id, SUM(amount) AS revenue, COUNT(*) AS orders
FROM sales_prod.silver.orders
GROUP BY ALL;

CREATE OR REFRESH MATERIALIZED VIEW sales_prod.products.regional_sales
COMMENT 'Certified: regional sales for analysts and store managers'
WITH ROW FILTER customer_prod.security.region_filter ON (region)
AS SELECT sale_date, region, SUM(revenue) AS revenue
FROM sales_prod.gold.daily_sales GROUP BY ALL;
