-- Mastering Databricks Unity Catalog | Chapter 10: OpenSharing and Secure Data Collaboration | 10.7 Practical OpenSharing Implementation | Step 1: Prepare the Data to Share

CREATE OR REPLACE VIEW retail_prod.gold.supplier_weekly_sales AS
SELECT supplier_id, product_id, date_trunc('WEEK', order_date) AS week,
       SUM(quantity) AS units, SUM(amount) AS sales
FROM retail_prod.gold.order_lines
GROUP BY ALL;
