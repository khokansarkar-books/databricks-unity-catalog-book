-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.4 Implement Access Control and ABAC | Step 5: Row Filter for Store Managers

CREATE TABLE IF NOT EXISTS customer_prod.security.region_access
  (region STRING, group_name STRING);
INSERT INTO customer_prod.security.region_access
  VALUES ('South', 'store-managers-south'), ('North', 'store-managers-north');

CREATE OR REPLACE FUNCTION customer_prod.security.region_filter(r STRING)
RETURN is_account_group_member('retail-analysts')
    OR EXISTS (SELECT 1 FROM customer_prod.security.region_access m
               WHERE m.region = r
                 AND is_account_group_member(m.group_name));
