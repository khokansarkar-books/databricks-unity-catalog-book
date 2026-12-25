-- Mastering Databricks Unity Catalog | Chapter 5: Identity Management and Access Control | 5.7 Hands-On Permission Management | Step 6: Verify Access

SHOW GRANTS ON SCHEMA sales_prod.reporting;

SELECT grantee, privilege_type, inherited_from
FROM system.information_schema.schema_privileges
WHERE catalog_name = 'sales_prod';
