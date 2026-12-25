-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.7 End-to-End Pipeline Example | Step 2: Ingest into Bronze

CREATE OR REFRESH STREAMING TABLE retail_prod.bronze.orders_raw
COMMENT 'Raw store orders as received'
AS SELECT *, _metadata.file_path AS source_file,
          current_timestamp() AS ingested_at
FROM STREAM read_files(
  '/Volumes/retail_prod/bronze/raw_files/orders/',
  format => 'json');
