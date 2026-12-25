-- Mastering Databricks Unity Catalog | Chapter 11: Lakehouse Federation and External Data Sources | 11.3 Federated Queries

GRANT USE CATALOG ON CATALOG orders_ext TO `retail-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA orders_ext.public TO `retail-analysts`;

-- Join live operational orders with governed lakehouse data
SELECT c.region, COUNT(*) AS open_orders
FROM orders_ext.public.orders o
JOIN retail_prod.gold.customers c ON o.customer_id = c.customer_id
WHERE o.status = 'OPEN'
  AND o.created_at >= current_date() - INTERVAL 1 DAY
GROUP BY c.region;
