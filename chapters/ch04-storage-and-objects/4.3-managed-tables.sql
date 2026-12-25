-- Mastering Databricks Unity Catalog | Chapter 4: Storage Management and Data Objects | 4.3 Managed and External Tables | Managed Tables

CREATE TABLE retail_prod.sales.orders (
  order_id    BIGINT,
  customer_id BIGINT,
  order_date  DATE,
  amount      DECIMAL(12,2))
COMMENT 'Customer orders';
