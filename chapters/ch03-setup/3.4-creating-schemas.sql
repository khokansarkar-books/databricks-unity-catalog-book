-- Mastering Databricks Unity Catalog | Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP | 3.4 Creating Catalogs and Schemas | Creating Schemas

USE CATALOG finance_prod;
CREATE SCHEMA IF NOT EXISTS payments COMMENT 'Payment transactions';
CREATE SCHEMA IF NOT EXISTS ledger COMMENT 'General ledger';
