-- Mastering Databricks Unity Catalog | Chapter 5: Identity Management and Access Control | 5.4 GRANT, REVOKE, and Permission Inheritance | How Inheritance Works

-- Analysts can read every current and future table in the schema
GRANT USE CATALOG ON CATALOG sales_prod TO `sales-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA sales_prod.reporting
  TO `sales-analysts`;
