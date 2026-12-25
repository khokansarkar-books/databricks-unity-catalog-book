-- Mastering Databricks Unity Catalog | Chapter 5: Identity Management and Access Control | 5.7 Hands-On Permission Management | Step 2: Grant Read Access to Analysts

GRANT USE CATALOG ON CATALOG sales_prod TO `sales-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA sales_prod.reporting
  TO `sales-analysts`;
