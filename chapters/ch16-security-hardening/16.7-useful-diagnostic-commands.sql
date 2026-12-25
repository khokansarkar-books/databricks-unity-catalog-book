-- Mastering Databricks Unity Catalog | Chapter 16: Security Hardening, Monitoring, and Production Best Practices | 16.7 Troubleshooting Common Issues | Useful Diagnostic Commands

SELECT current_user(), current_catalog(), current_schema();
SHOW GRANTS `retail-analysts` ON SCHEMA retail_prod.gold;
DESCRIBE EXTENDED retail_prod.gold.daily_sales;
SHOW STORAGE CREDENTIALS;
VALIDATE STORAGE CREDENTIAL `retail-uc-credential`
  URL 's3://acme-retail-uc/prod';
