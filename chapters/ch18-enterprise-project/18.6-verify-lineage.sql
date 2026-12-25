-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.6 Implement Lineage and Auditing | Step 9: Verify Lineage

SELECT source_table_full_name, target_table_full_name, event_time
FROM system.access.table_lineage
WHERE target_table_full_name = 'sales_prod.products.regional_sales'
ORDER BY event_time DESC;
