-- Mastering Databricks Unity Catalog | Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP | 3.4 Creating Catalogs and Schemas | Granting Initial Access

GRANT USE CATALOG ON CATALOG finance_prod TO `finance-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA finance_prod.payments
  TO `finance-analysts`;
