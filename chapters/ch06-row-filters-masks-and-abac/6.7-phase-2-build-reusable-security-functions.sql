-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.7 Enterprise Access Control Implementation | Phase 2: Build Reusable Security Functions

CREATE SCHEMA IF NOT EXISTS acme_prod.security;
ALTER SCHEMA acme_prod.security OWNER TO `security-admins`;
GRANT USE SCHEMA, EXECUTE ON SCHEMA acme_prod.security
  TO `data-engineers`;
