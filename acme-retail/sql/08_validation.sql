-- Acme Retail | Step 14 (section 18.9): validate security and governance
--
-- Part 1 checks the row counts from the sample data. Run it as yourself
-- (a member of retail-analysts, or the owner, sees every region).
-- Part 2 is the book's access tests: run each block as the user named.

-- Part 1: expected row counts (also checked offline by tests/check_sample_counts.py)
SELECT t.name, t.expected, t.actual,
       CASE WHEN t.expected = t.actual THEN 'ok' ELSE 'CHECK' END AS result
FROM (
  SELECT 'bronze.orders_raw' AS name, 600 AS expected,
         (SELECT COUNT(*) FROM sales_prod.bronze.orders_raw) AS actual
  UNION ALL SELECT 'silver.orders', 594,
         (SELECT COUNT(*) FROM sales_prod.silver.orders)
  UNION ALL SELECT 'gold.daily_sales', 174,
         (SELECT COUNT(*) FROM sales_prod.gold.daily_sales)
  UNION ALL SELECT 'products.regional_sales', 12,
         (SELECT COUNT(*) FROM sales_prod.products.regional_sales)
  UNION ALL SELECT 'supplier_weekly_sales for SUP-2207', 3,
         (SELECT COUNT(*) FROM sales_prod.products.supplier_weekly_sales
          WHERE supplier_id = 'SUP-2207')
) t;

-- Part 2: access tests, as printed in section 18.9

-- As a member of retail-analysts: should succeed
SELECT * FROM sales_prod.products.regional_sales LIMIT 10;

-- As a member of retail-analysts: should fail with PERMISSION_DENIED
SELECT * FROM sales_prod.bronze.orders_raw LIMIT 10;

-- As a store manager for region 'South': only South rows returned
-- (a user in store-managers and store-managers-south, not in retail-analysts;
--  with the sample data that is 3 rows)
SELECT DISTINCT region FROM sales_prod.products.regional_sales;

-- As an analyst outside customer-pii-readers: email shows ***MASKED***
SELECT customer_id, email FROM customer_prod.products.customer_360 LIMIT 5;
