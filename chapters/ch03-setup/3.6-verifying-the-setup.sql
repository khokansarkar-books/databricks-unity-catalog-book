-- Mastering Databricks Unity Catalog | Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP | 3.6 Initial Configuration and Hands-On Setup | Verifying the Setup

SHOW GRANTS ON SCHEMA retail_dev.sales;
SELECT table_catalog, table_schema, table_name, table_type
  FROM retail_dev.information_schema.tables
  WHERE table_schema = 'sales';
