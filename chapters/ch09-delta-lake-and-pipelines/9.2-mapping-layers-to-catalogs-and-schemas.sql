-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.2 Medallion Architecture | Mapping Layers to Catalogs and Schemas

CREATE SCHEMA IF NOT EXISTS retail_prod.bronze
  COMMENT 'Raw ingested data. Engineering access only.';
CREATE SCHEMA IF NOT EXISTS retail_prod.silver
  COMMENT 'Cleaned and conformed data.';
CREATE SCHEMA IF NOT EXISTS retail_prod.gold
  COMMENT 'Business-ready data products.';
