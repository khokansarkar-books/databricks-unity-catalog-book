-- Acme Retail | Step 4 (section 18.4): role-based grants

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
GRANT USE SCHEMA, SELECT, MODIFY, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA sales_prod.silver TO `retail-pipeline-sp`;
GRANT USE SCHEMA, SELECT, MODIFY, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA sales_prod.gold TO `retail-pipeline-sp`;
GRANT USE SCHEMA, SELECT, MODIFY, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA sales_prod.products TO `retail-pipeline-sp`;

-- Added: the pipeline applies the region filter from Step 5
GRANT USE CATALOG ON CATALOG customer_prod TO `retail-pipeline-sp`;
GRANT USE SCHEMA ON SCHEMA customer_prod.security TO `retail-pipeline-sp`;

-- Discovery without data access for everyone
GRANT BROWSE ON CATALOG sales_prod TO `account users`;

-- Added: analysts read the customer product (Step 6 masks its PII)
GRANT USE CATALOG ON CATALOG customer_prod TO `retail-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA customer_prod.products
  TO `retail-analysts`;
