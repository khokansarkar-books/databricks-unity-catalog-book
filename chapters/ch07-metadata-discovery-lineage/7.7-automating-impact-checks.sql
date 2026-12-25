-- Mastering Databricks Unity Catalog | Chapter 7: Metadata Management, Data Discovery, and Lineage | 7.7 Impact Analysis | Automating Impact Checks

SELECT l.target_table_full_name, t.tag_value AS certified
FROM system.access.table_lineage l
JOIN system.information_schema.table_tags t
  ON l.target_table_full_name =
     concat_ws('.', t.catalog_name, t.schema_name, t.table_name)
WHERE l.source_table_full_name = 'acme_prod.sales.orders'
  AND t.tag_name = 'certified' AND t.tag_value = 'true';
