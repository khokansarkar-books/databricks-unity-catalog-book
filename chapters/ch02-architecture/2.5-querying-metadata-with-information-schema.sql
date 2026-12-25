-- Mastering Databricks Unity Catalog | Chapter 2: Unity Catalog Architecture and Core Components | 2.5 Metadata Management | Querying Metadata with INFORMATION_SCHEMA

SELECT table_schema, table_name, table_owner
FROM sales_prod.information_schema.tables
WHERE table_type = 'MANAGED';
