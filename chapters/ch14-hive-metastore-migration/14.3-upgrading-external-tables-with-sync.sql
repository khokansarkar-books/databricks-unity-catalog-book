-- Mastering Databricks Unity Catalog | Chapter 14: Migrating from Hive Metastore to Unity Catalog | 14.3 Table and Metadata Migration | Upgrading External Tables with SYNC

-- Preview the upgrade of a whole database
SYNC SCHEMA retail_prod.silver
  FROM hive_metastore.retail_silver DRY RUN;

-- Upgrade it
SYNC SCHEMA retail_prod.silver FROM hive_metastore.retail_silver;

-- Or one table at a time
SYNC TABLE retail_prod.silver.orders
  FROM hive_metastore.retail_silver.orders;
