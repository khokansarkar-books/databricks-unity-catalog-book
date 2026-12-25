-- Mastering Databricks Unity Catalog | Chapter 10: OpenSharing and Secure Data Collaboration | 10.7 Practical OpenSharing Implementation | Step 4: Grant the Share

GRANT SELECT ON SHARE supplier_sales TO RECIPIENT acme_supplier_co;
GRANT SELECT ON SHARE auditor_summary TO RECIPIENT external_auditor;
