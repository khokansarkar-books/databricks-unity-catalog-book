-- Mastering Databricks Unity Catalog | Chapter 7: Metadata Management, Data Discovery, and Lineage | 7.1 Technical and Business Metadata | Documenting Assets in Unity Catalog

COMMENT ON TABLE acme_prod.sales.orders IS
  'One row per order line. Source: ERP. Owner: sales-data-owners.';

ALTER TABLE acme_prod.sales.orders
  ALTER COLUMN net_amount COMMENT 'Order value after discounts, in INR';

ALTER TABLE acme_prod.sales.orders
  SET TAGS ('certified' = 'true', 'domain' = 'sales');
