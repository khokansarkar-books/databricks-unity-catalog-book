-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.2 Column Masking | Creating and Applying a Column Mask

CREATE FUNCTION acme_prod.security.mask_email(email STRING)
RETURN CASE
  WHEN is_account_group_member('pii-readers') THEN email
  ELSE concat('***@', split(email, '@')[1])
END;

ALTER TABLE acme_prod.crm.customers
  ALTER COLUMN email SET MASK acme_prod.security.mask_email;
