-- Mastering Databricks Unity Catalog | Chapter 5: Identity Management and Access Control | 5.4 GRANT, REVOKE, and Permission Inheritance | Inspecting Effective Privileges

SHOW GRANTS ON SCHEMA sales_prod.reporting;
SHOW GRANTS `sales-analysts` ON CATALOG sales_prod;

SELECT grantee, table_name, privilege_type
FROM system.information_schema.table_privileges
WHERE table_catalog = 'sales_prod';
