-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.5 Build Governed Medallion Pipelines | Step 8: Gold and Data Products

CREATE OR REFRESH MATERIALIZED VIEW sales_prod.gold.daily_sales
COMMENT 'Daily sales by store, region, and product'
AS SELECT date(order_ts) AS sale_date, store_id, region, product_id,
          supplier_id, SUM(amount) AS revenue, COUNT(*) AS orders
FROM sales_prod.silver.orders
GROUP BY ALL;

CREATE OR REFRESH MATERIALIZED VIEW sales_prod.products.regional_sales
COMMENT 'Certified: regional sales for analysts and store managers'
WITH ROW FILTER customer_prod.security.region_filter ON (region)
AS SELECT sale_date, region, SUM(revenue) AS revenue
FROM sales_prod.gold.daily_sales GROUP BY ALL;
