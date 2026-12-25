-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.7 Configure OpenSharing | Step 11: Prepare the Shared Data

CREATE OR REPLACE VIEW sales_prod.products.supplier_weekly_sales
COMMENT 'Weekly sales by supplier and product, no customer data'
AS SELECT supplier_id, product_id,
          date_trunc('WEEK', sale_date) AS week,
          SUM(revenue) AS revenue, SUM(orders) AS orders
FROM sales_prod.gold.daily_sales
GROUP BY ALL;
