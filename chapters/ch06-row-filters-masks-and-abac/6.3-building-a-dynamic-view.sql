-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.3 Dynamic Views | Building a Dynamic View

CREATE VIEW acme_prod.sales.orders_secure AS
SELECT
  order_id,
  region,
  CASE WHEN is_account_group_member('finance')
       THEN order_value ELSE NULL END AS order_value,
  customer_id
FROM acme_prod.sales.orders
WHERE is_account_group_member('global-sales')
   OR region IN (SELECT region FROM acme_prod.security.region_access
                 WHERE is_account_group_member(group_name));
