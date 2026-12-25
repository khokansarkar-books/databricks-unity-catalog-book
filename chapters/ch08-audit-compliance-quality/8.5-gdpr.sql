-- Mastering Databricks Unity Catalog | Chapter 8: Auditing, Compliance, and Data Quality | 8.5 GDPR, HIPAA, and India DPDP Considerations | GDPR

DELETE FROM acme_prod.crm.customers WHERE customer_id = 'C-10293';
-- After the configured retention period:
VACUUM acme_prod.crm.customers;
