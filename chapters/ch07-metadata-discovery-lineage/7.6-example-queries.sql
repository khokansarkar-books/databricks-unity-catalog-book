-- Mastering Databricks Unity Catalog | Chapter 7: Metadata Management, Data Discovery, and Lineage | 7.6 Lineage APIs and System Tables | Example Queries

SELECT DISTINCT target_table_full_name, entity_type, entity_id
FROM system.access.table_lineage
WHERE source_table_full_name = 'acme_prod.sales.orders'
  AND event_date >= current_date() - INTERVAL 30 DAYS
  AND target_table_full_name IS NOT NULL;
