-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.4 Implement Access Control and ABAC | Step 6: ABAC for Personal Data

CREATE OR REPLACE FUNCTION customer_prod.security.mask_pii(v STRING)
RETURN '***MASKED***';

ALTER TABLE customer_prod.products.customer_360
  ALTER COLUMN email SET TAGS ('classification' = 'pii');

CREATE POLICY mask_pii_columns ON CATALOG customer_prod
  COLUMN MASK customer_prod.security.mask_pii
  TO `account users` EXCEPT `customer-pii-readers`
  FOR TABLES
  MATCH COLUMNS has_tag_value('classification', 'pii') AS c
  ON COLUMN c;
