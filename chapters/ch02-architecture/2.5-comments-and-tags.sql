-- Mastering Databricks Unity Catalog | Chapter 2: Unity Catalog Architecture and Core Components | 2.5 Metadata Management | Comments and Tags

COMMENT ON TABLE sales_prod.orders.order_lines
  IS 'One row per order line; source: ERP nightly load';

ALTER TABLE sales_prod.orders.order_lines
  ALTER COLUMN customer_email SET TAGS ('pii' = 'email');
