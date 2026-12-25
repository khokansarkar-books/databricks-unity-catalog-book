-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.5 Governed Tags and Policies | Applying Tags

ALTER TABLE acme_prod.crm.customers
  ALTER COLUMN email SET TAGS ('pii' = 'email');

ALTER TABLE acme_prod.crm.customers
  SET TAGS ('sensitivity' = 'confidential', 'domain' = 'sales');
