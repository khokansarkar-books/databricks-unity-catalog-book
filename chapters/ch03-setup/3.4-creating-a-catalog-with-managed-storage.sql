-- Mastering Databricks Unity Catalog | Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP | 3.4 Creating Catalogs and Schemas | Creating a Catalog with Managed Storage

CREATE CATALOG IF NOT EXISTS finance_prod
  MANAGED LOCATION 's3://acme-finance-prod/managed'
  COMMENT 'Production finance data';
