-- Acme Retail | Steps 11 and 12 (section 18.7): share weekly sales with Northwind Foods
--
-- Needs CREATE SHARE and CREATE RECIPIENT on the metastore (or metastore
-- admin), and OpenSharing (Delta Sharing) enabled for your metastore.
-- CREATE RECIPIENT without a sharing identifier makes an open sharing
-- recipient: send the activation link it returns to the supplier.

-- Step 11: the shared data
CREATE OR REPLACE VIEW sales_prod.products.supplier_weekly_sales
COMMENT 'Weekly sales by supplier and product, no customer data'
AS SELECT supplier_id, product_id,
          date_trunc('WEEK', sale_date) AS week,
          SUM(revenue) AS revenue, SUM(orders) AS orders
FROM sales_prod.gold.daily_sales
GROUP BY ALL;

-- To give each supplier only its own rows from one shared view, use this
-- dynamic view instead (Chapter 10). CURRENT_RECIPIENT works only when the
-- view is read through a share; to test as the provider, run
-- SET RECIPIENT northwind_foods; before querying the view.
-- CREATE OR REPLACE VIEW sales_prod.products.supplier_weekly_sales AS
-- SELECT supplier_id, product_id, date_trunc('WEEK', sale_date) AS week,
--        SUM(revenue) AS revenue, SUM(orders) AS orders
-- FROM sales_prod.gold.daily_sales
-- WHERE supplier_id = CURRENT_RECIPIENT('supplier_id')
-- GROUP BY ALL;

-- Step 12: share and recipient
CREATE SHARE supplier_sales COMMENT 'Weekly sales for suppliers';

ALTER SHARE supplier_sales ADD VIEW sales_prod.products.supplier_weekly_sales;

CREATE RECIPIENT northwind_foods
  COMMENT 'Open sharing. Agreement DSA-2026-031.';
ALTER RECIPIENT northwind_foods
  SET PROPERTIES ('supplier_id' = 'SUP-2207');

GRANT SELECT ON SHARE supplier_sales TO RECIPIENT northwind_foods;

-- Check
SHOW ALL IN SHARE supplier_sales;
DESCRIBE RECIPIENT northwind_foods;
