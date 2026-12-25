-- Mastering Databricks Unity Catalog | Chapter 8: Auditing, Compliance, and Data Quality | 8.4 Data Quality Monitoring | Prevent: Table Constraints

ALTER TABLE acme_prod.sales.orders
  ADD CONSTRAINT valid_amount CHECK (net_amount >= 0);

ALTER TABLE acme_prod.sales.orders
  ALTER COLUMN order_id SET NOT NULL;
