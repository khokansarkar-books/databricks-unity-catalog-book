-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.9 Validate Security and Governance | Step 15: Access Tests

-- As a member of retail-analysts: should succeed
SELECT * FROM sales_prod.products.regional_sales LIMIT 10;

-- As a member of retail-analysts: should fail with PERMISSION_DENIED
SELECT * FROM sales_prod.bronze.orders_raw LIMIT 10;

-- As a store manager for region 'South': only South rows returned
SELECT DISTINCT region FROM sales_prod.products.regional_sales;

-- As an analyst outside customer-pii-readers: email shows ***MASKED***
SELECT customer_id, email FROM customer_prod.products.customer_360 LIMIT 5;
