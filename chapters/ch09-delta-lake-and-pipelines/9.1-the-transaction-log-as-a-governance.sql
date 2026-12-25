-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.1 Delta Lake Integration | The Transaction Log as a Governance Asset

-- Who changed this table, and how?
DESCRIBE HISTORY retail_prod.silver.orders;

-- Query the table as it was before yesterday's load
SELECT * FROM retail_prod.silver.orders VERSION AS OF 41;

-- Roll back a faulty load
RESTORE TABLE retail_prod.silver.orders TO VERSION AS OF 41;
