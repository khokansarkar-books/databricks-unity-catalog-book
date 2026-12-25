-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.7 Enterprise Access Control Implementation | Phase 1: Classify the Data

ALTER TABLE acme_prod.crm.customers
  ALTER COLUMN email SET TAGS ('pii' = 'email');
ALTER TABLE acme_prod.crm.customers
  ALTER COLUMN phone SET TAGS ('pii' = 'phone');
ALTER TABLE acme_prod.crm.customers
  SET TAGS ('sensitivity' = 'confidential');
