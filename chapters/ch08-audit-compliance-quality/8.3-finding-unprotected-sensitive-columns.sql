-- Mastering Databricks Unity Catalog | Chapter 8: Auditing, Compliance, and Data Quality | 8.3 Sensitive Data Classification | Finding Unprotected Sensitive Columns

SELECT t.catalog_name, t.schema_name, t.table_name,
       t.column_name, t.tag_value
FROM system.information_schema.column_tags t
LEFT JOIN system.information_schema.column_masks m
  ON  t.catalog_name = m.table_catalog
  AND t.schema_name  = m.table_schema
  AND t.table_name   = m.table_name
  AND t.column_name  = m.column_name
WHERE t.tag_name = 'pii'
  AND m.mask_name IS NULL;
