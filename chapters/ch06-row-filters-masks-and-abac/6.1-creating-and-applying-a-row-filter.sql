-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.1 Row-Level Security | Creating and Applying a Row Filter

CREATE FUNCTION acme_prod.security.region_filter(region STRING)
RETURN is_account_group_member('global-sales')
    OR (region = 'EMEA' AND is_account_group_member('sales-emea'))
    OR (region = 'APAC' AND is_account_group_member('sales-apac'))
    OR (region = 'AMER' AND is_account_group_member('sales-amer'));

ALTER TABLE acme_prod.sales.orders
  SET ROW FILTER acme_prod.security.region_filter ON (region);
