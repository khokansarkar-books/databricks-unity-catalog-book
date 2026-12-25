-- Acme Retail | Clean up
--
-- Permanently deletes everything this project created. Run
-- `databricks bundle destroy -t dev` first if you deployed the bundle.
-- Run as the owner of the objects, or a metastore admin.

DROP RECIPIENT IF EXISTS northwind_foods;
DROP SHARE IF EXISTS supplier_sales;

DROP CATALOG IF EXISTS sales_prod CASCADE;
DROP CATALOG IF EXISTS customer_prod CASCADE;
DROP CATALOG IF EXISTS supply_prod CASCADE;
DROP CATALOG IF EXISTS shared_prod CASCADE;

-- If you created them only for this project:
-- DROP EXTERNAL LOCATION IF EXISTS acme_prod_loc;
-- DROP STORAGE CREDENTIAL IF EXISTS acme_prod_cred;
