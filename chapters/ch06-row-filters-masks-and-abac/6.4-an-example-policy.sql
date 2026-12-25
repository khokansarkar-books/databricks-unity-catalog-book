-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.4 Attribute-Based Access Control (ABAC) | An Example Policy

CREATE POLICY mask_pii_email
ON CATALOG acme_prod
COMMENT 'Mask email columns for non-PII readers'
COLUMN MASK acme_prod.security.mask_email
TO `account users` EXCEPT `pii-readers`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'email') AS email_col
ON COLUMN email_col;
