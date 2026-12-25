-- Mastering Databricks Unity Catalog | Chapter 14: Migrating from Hive Metastore to Unity Catalog | 14.6 Migration Tools and Strategies | Strategies

CREATE TABLE IF NOT EXISTS platform_ops.migration.register (
  source_name   STRING,  target_name STRING,
  method        STRING,  wave        INT,
  owner_group   STRING,  status      STRING,
  validated_at  TIMESTAMP, cutover_at TIMESTAMP);
