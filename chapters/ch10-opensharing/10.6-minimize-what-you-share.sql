-- Mastering Databricks Unity Catalog | Chapter 10: OpenSharing and Secure Data Collaboration | 10.6 Cross-Organization Sharing | Minimize What You Share

-- Each supplier sees only its own rows from one shared table
ALTER SHARE supplier_sales ADD TABLE retail_prod.gold.supplier_sales
  PARTITION (supplier_id = CURRENT_RECIPIENT('supplier_id'))
  AS sales.supplier_sales;

ALTER RECIPIENT acme_supplier_co
  SET PROPERTIES ('supplier_id' = 'SUP-1042');
