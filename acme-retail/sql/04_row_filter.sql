-- Acme Retail | Step 5 (section 18.4): row filter for store managers
--
-- Members of retail-analysts see every region. Other users see only the
-- regions mapped to their groups in region_access. The filter is attached
-- to sales_prod.products.regional_sales when the pipeline creates it
-- (pipeline/orders_pipeline.sql), because row filters on materialized views
-- are set in the CREATE statement.
--
-- Test with users who are in store-managers and store-managers-south but
-- NOT in retail-analysts.

CREATE TABLE IF NOT EXISTS customer_prod.security.region_access
  (region STRING, group_name STRING);
INSERT INTO customer_prod.security.region_access
  VALUES ('South', 'store-managers-south'), ('North', 'store-managers-north');

CREATE OR REPLACE FUNCTION customer_prod.security.region_filter(r STRING)
RETURN is_account_group_member('retail-analysts')
    OR EXISTS (SELECT 1 FROM customer_prod.security.region_access m
               WHERE m.region = r
                 AND is_account_group_member(m.group_name));

-- Added: whoever creates or refreshes the pipeline needs to run the function
GRANT EXECUTE ON FUNCTION customer_prod.security.region_filter
  TO `retail-pipeline-sp`;
