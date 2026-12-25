-- Mastering Databricks Unity Catalog | Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP | 3.6 Initial Configuration and Hands-On Setup | Lab Steps

CREATE EXTERNAL LOCATION acme_retail_loc
  URL 's3://acme-retail-uc/'
  WITH (STORAGE CREDENTIAL acme_retail_cred);

CREATE CATALOG retail_dev  MANAGED LOCATION 's3://acme-retail-uc/dev';
CREATE CATALOG retail_prod MANAGED LOCATION 's3://acme-retail-uc/prod';
CREATE SCHEMA retail_dev.sales;
CREATE SCHEMA retail_dev.raw;

CREATE TABLE retail_dev.sales.orders (
  order_id BIGINT, customer_id BIGINT,
  order_date DATE, amount DECIMAL(12,2));
CREATE VOLUME retail_dev.raw.landing;

GRANT USE CATALOG, CREATE SCHEMA ON CATALOG retail_dev
  TO `acme-data-engineers`;
GRANT USE SCHEMA, CREATE TABLE, SELECT, MODIFY
  ON SCHEMA retail_dev.sales TO `acme-data-engineers`;
GRANT USE CATALOG ON CATALOG retail_dev TO `acme-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA retail_dev.sales TO `acme-analysts`;
