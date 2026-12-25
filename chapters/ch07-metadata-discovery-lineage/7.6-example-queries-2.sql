-- Mastering Databricks Unity Catalog | Chapter 7: Metadata Management, Data Discovery, and Lineage | 7.6 Lineage APIs and System Tables | Example Queries

SELECT DISTINCT target_table_full_name, target_column_name
FROM system.access.column_lineage
WHERE source_table_full_name = 'acme_prod.crm.customers'
  AND source_column_name = 'email';
