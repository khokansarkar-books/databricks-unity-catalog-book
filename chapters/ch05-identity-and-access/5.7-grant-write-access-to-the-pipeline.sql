-- Mastering Databricks Unity Catalog | Chapter 5: Identity Management and Access Control | 5.7 Hands-On Permission Management | Step 4: Grant Write Access to the Pipeline

GRANT USE CATALOG ON CATALOG sales_prod TO `sp-sales-pipeline`;
GRANT USE SCHEMA, SELECT, MODIFY, CREATE TABLE
  ON SCHEMA sales_prod.orders TO `sp-sales-pipeline`;
