-- Mastering Databricks Unity Catalog | Chapter 10: OpenSharing and Secure Data Collaboration | 10.7 Practical OpenSharing Implementation | Step 2: Create the Share

CREATE SHARE IF NOT EXISTS supplier_sales
  COMMENT 'Weekly sales for suppliers. Agreement DSA-2026-014.';

ALTER SHARE supplier_sales
  ADD VIEW retail_prod.gold.supplier_weekly_sales
  AS sales.weekly_sales;
