-- Mastering Databricks Unity Catalog | Chapter 17: Real-World Enterprise Use Cases and Architecture Decisions | 17.1 Banking and Financial Services | Key Controls

-- Certified regulatory tables must not depend on sandbox data
SELECT DISTINCT source_table_full_name
FROM system.access.table_lineage
WHERE target_table_full_name LIKE 'regulatory_prod.%'
  AND source_table_full_name LIKE '%sandbox%';
