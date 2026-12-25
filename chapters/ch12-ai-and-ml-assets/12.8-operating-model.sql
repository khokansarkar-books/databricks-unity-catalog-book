-- Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.8 Enterprise AI Governance Architecture | Operating Model

-- Which feature tables are derived from PII-tagged tables?
SELECT DISTINCT l.target_table_full_name AS downstream, t.catalog_name,
       t.schema_name, t.table_name
FROM system.access.table_lineage l
JOIN system.information_schema.table_tags t
  ON l.source_table_full_name =
     concat_ws('.', t.catalog_name, t.schema_name, t.table_name)
WHERE t.tag_name = 'pii'
  AND l.target_table_full_name LIKE 'retail_prod.features.%';
