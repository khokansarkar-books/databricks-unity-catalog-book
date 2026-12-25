-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.4 Governed ETL Pipelines | Privileges a Pipeline Needs

GRANT USE CATALOG ON CATALOG retail_prod TO `retail-pipeline-sp`;
GRANT USE SCHEMA, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA retail_prod.bronze TO `retail-pipeline-sp`;
GRANT USE SCHEMA, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA retail_prod.silver TO `retail-pipeline-sp`;
GRANT USE SCHEMA, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA retail_prod.gold TO `retail-pipeline-sp`;
GRANT READ VOLUME ON VOLUME retail_prod.bronze.raw_files
  TO `retail-pipeline-sp`;
