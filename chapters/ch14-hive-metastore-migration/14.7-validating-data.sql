-- Mastering Databricks Unity Catalog | Chapter 14: Migrating from Hive Metastore to Unity Catalog | 14.7 Validation and Rollback Planning | Validating Data

SELECT 'hive' AS side, COUNT(*) AS rows, SUM(amount) AS total
FROM hive_metastore.retail_gold.daily_sales
UNION ALL
SELECT 'uc', COUNT(*), SUM(amount)
FROM retail_prod.gold.daily_sales;

-- Rows present in one table but not the other
SELECT * FROM hive_metastore.retail_gold.daily_sales
EXCEPT
SELECT * FROM retail_prod.gold.daily_sales;
