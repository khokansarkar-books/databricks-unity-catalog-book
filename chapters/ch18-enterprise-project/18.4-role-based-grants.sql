-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.4 Implement Access Control and ABAC | Step 4: Role-Based Grants

-- Analysts: certified products only
GRANT USE CATALOG ON CATALOG sales_prod TO `retail-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA sales_prod.products
  TO `retail-analysts`;

-- Store managers: the same products, filtered by region in Step 5
GRANT USE CATALOG ON CATALOG sales_prod TO `store-managers`;
GRANT USE SCHEMA, SELECT ON SCHEMA sales_prod.products
  TO `store-managers`;

-- Production pipeline writes to its layers
GRANT USE CATALOG ON CATALOG sales_prod TO `retail-pipeline-sp`;
GRANT USE SCHEMA, SELECT, MODIFY, CREATE TABLE,
      CREATE MATERIALIZED VIEW, READ VOLUME
  ON SCHEMA sales_prod.bronze TO `retail-pipeline-sp`;
-- Repeat for sales_prod.silver, sales_prod.gold and sales_prod.products

-- Discovery without data access for everyone
GRANT BROWSE ON CATALOG sales_prod TO `account users`;
