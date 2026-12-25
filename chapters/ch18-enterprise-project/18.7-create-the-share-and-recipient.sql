-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.7 Configure OpenSharing | Step 12: Create the Share and Recipient

CREATE SHARE supplier_sales COMMENT 'Weekly sales for suppliers';

ALTER SHARE supplier_sales ADD VIEW sales_prod.products.supplier_weekly_sales;

CREATE RECIPIENT northwind_foods
  COMMENT 'Open sharing. Agreement DSA-2026-031.';
ALTER RECIPIENT northwind_foods
  SET PROPERTIES ('supplier_id' = 'SUP-2207');

GRANT SELECT ON SHARE supplier_sales TO RECIPIENT northwind_foods;
