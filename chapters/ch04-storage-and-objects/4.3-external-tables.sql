-- Mastering Databricks Unity Catalog | Chapter 4: Storage Management and Data Objects | 4.3 Managed and External Tables | External Tables

CREATE TABLE retail_prod.partner.supplier_feed
  USING DELTA
  LOCATION 's3://acme-partner-feeds/suppliers/';
