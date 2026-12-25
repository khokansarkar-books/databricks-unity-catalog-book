-- Mastering Databricks Unity Catalog | Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP | 3.5 AWS S3, Azure ADLS, and Google Cloud Storage Integration | Step 3: Create an External Location

CREATE EXTERNAL LOCATION IF NOT EXISTS finance_prod_storage
  URL 's3://acme-finance-prod/'
  WITH (STORAGE CREDENTIAL finance_prod_cred)
  COMMENT 'Finance production bucket';
