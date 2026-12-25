-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.7 End-to-End Pipeline Example | Step 6: Grant Access and Certify

GRANT USE CATALOG ON CATALOG retail_prod TO `retail-analysts`;
GRANT USE SCHEMA ON SCHEMA retail_prod.gold TO `retail-analysts`;
GRANT SELECT ON TABLE retail_prod.gold.daily_store_sales
  TO `retail-analysts`;

ALTER MATERIALIZED VIEW retail_prod.gold.daily_store_sales
  SET TAGS ('certified' = 'true', 'domain' = 'retail');
