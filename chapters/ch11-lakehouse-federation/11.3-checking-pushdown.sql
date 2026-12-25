-- Mastering Databricks Unity Catalog | Chapter 11: Lakehouse Federation and External Data Sources | 11.3 Federated Queries | Checking Pushdown

EXPLAIN FORMATTED
SELECT order_id, amount FROM orders_ext.public.orders
WHERE status = 'OPEN';
