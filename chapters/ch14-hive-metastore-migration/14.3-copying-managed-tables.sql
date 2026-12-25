-- Mastering Databricks Unity Catalog | Chapter 14: Migrating from Hive Metastore to Unity Catalog | 14.3 Table and Metadata Migration | Copying Managed Tables

CREATE OR REPLACE TABLE retail_prod.gold.daily_sales
  DEEP CLONE hive_metastore.retail_gold.daily_sales;

CREATE TABLE retail_prod.bronze.legacy_events
AS SELECT * FROM hive_metastore.retail_raw.legacy_events_csv;
