-- Mastering Databricks Unity Catalog | Chapter 5: Identity Management and Access Control | 5.4 GRANT, REVOKE, and Permission Inheritance | Granting and Revoking Privileges

GRANT USE CATALOG ON CATALOG sales_prod TO `sales-analysts`;
GRANT USE SCHEMA ON SCHEMA sales_prod.orders TO `sales-analysts`;
GRANT SELECT ON TABLE sales_prod.orders.order_lines
  TO `sales-analysts`;

REVOKE SELECT ON TABLE sales_prod.orders.order_lines
  FROM `sales-analysts`;
