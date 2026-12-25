-- Mastering Databricks Unity Catalog | Chapter 4: Storage Management and Data Objects | 4.3 Managed and External Tables | Catalog Commits and Writes from Other Engines

CREATE TABLE retail_prod.sales.payments (
  payment_id BIGINT,
  order_id   BIGINT,
  amount     DECIMAL(12,2))
TBLPROPERTIES ('delta.feature.catalogManaged' = 'supported');

ALTER TABLE retail_prod.sales.orders
  SET TBLPROPERTIES ('delta.feature.catalogManaged' = 'supported');
