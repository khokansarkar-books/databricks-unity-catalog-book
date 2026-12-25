-- Acme Retail | Step 6 (section 18.4): ABAC for personal data
--
-- The book masks the email column of customer_prod.products.customer_360
-- but does not show how that table is built. A small sample table is
-- created here so the policy has something to protect.
--
-- Needs governed tags and ABAC enabled in your account, and Databricks
-- Runtime 16.4 or above (or a SQL warehouse) for the users who query.
-- The tag key 'classification' must exist as a governed tag with the
-- allowed value 'pii'; create it in Catalog Explorer > Govern > Governed tags.

-- Added: sample customer table (10 rows)
CREATE OR REPLACE TABLE customer_prod.products.customer_360 (
  customer_id STRING, full_name STRING, email STRING, region STRING,
  loyalty_tier STRING, lifetime_value DECIMAL(12,2)
) COMMENT 'Certified customer profile, one row per customer (sample data)';

INSERT INTO customer_prod.products.customer_360 VALUES
  ('C-00001', 'Asha Rao',      'asha.rao@example.com',      'South', 'Gold',   1840.20),
  ('C-00002', 'Ben Carter',    'ben.carter@example.com',    'North', 'Silver',  612.75),
  ('C-00003', 'Chen Li',       'chen.li@example.com',       'East',  'Bronze',  203.10),
  ('C-00004', 'Diya Sen',      'diya.sen@example.com',      'West',  'Gold',   2210.00),
  ('C-00005', 'Elena Moreno',  'elena.moreno@example.com',  'South', 'Silver',  745.60),
  ('C-00006', 'Farid Khan',    'farid.khan@example.com',    'North', 'Bronze',  150.90),
  ('C-00007', 'Grace Okafor',  'grace.okafor@example.com',  'East',  'Gold',   1999.99),
  ('C-00008', 'Hiro Tanaka',   'hiro.tanaka@example.com',   'West',  'Silver',  530.45),
  ('C-00009', 'Isla Murphy',   'isla.murphy@example.com',   'South', 'Bronze',   99.00),
  ('C-00010', 'Jonas Weber',   'jonas.weber@example.com',   'North', 'Gold',   1320.30);

-- As printed in section 18.4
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
