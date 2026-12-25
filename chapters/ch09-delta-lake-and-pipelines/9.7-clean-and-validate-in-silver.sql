-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.7 End-to-End Pipeline Example | Step 3: Clean and Validate in Silver

ALTER TABLE retail_prod.silver.orders
  ALTER COLUMN customer_id SET TAGS ('pii' = 'customer_id');
