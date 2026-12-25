-- Mastering Databricks Unity Catalog | Chapter 11: Lakehouse Federation and External Data Sources | 11.5 Federation vs Ingestion

-- Promote a heavily used foreign table into the lakehouse
CREATE OR REFRESH MATERIALIZED VIEW retail_prod.bronze.orders_snapshot
AS SELECT * FROM orders_ext.public.orders
WHERE created_at >= '2024-01-01';
