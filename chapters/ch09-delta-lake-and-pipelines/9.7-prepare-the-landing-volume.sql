-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.7 End-to-End Pipeline Example | Step 1: Prepare the Landing Volume

CREATE VOLUME IF NOT EXISTS retail_prod.bronze.raw_files
  COMMENT 'Landing zone for raw store order files';

GRANT READ VOLUME ON VOLUME retail_prod.bronze.raw_files
  TO `retail-pipeline-sp`;
GRANT WRITE VOLUME ON VOLUME retail_prod.bronze.raw_files
  TO `store-ingest-sp`;
