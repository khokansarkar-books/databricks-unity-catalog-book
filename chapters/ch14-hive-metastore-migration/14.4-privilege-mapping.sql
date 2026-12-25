-- Mastering Databricks Unity Catalog | Chapter 14: Migrating from Hive Metastore to Unity Catalog | 14.4 Permission Mapping | Privilege Mapping

-- Inspect legacy grants on a Hive database
SHOW GRANTS ON SCHEMA hive_metastore.retail_gold;

-- Recreate them in Unity Catalog against account groups
GRANT USE CATALOG ON CATALOG retail_prod TO `retail-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA retail_prod.gold
  TO `retail-analysts`;
