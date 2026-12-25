-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.6 Implement Lineage and Auditing | Step 10: Retain and Monitor Audit Data

CREATE TABLE IF NOT EXISTS shared_prod.governance.uc_audit
AS SELECT * FROM system.access.audit WHERE 1 = 0;

INSERT INTO shared_prod.governance.uc_audit
SELECT * FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND event_date = current_date() - INTERVAL 1 DAY;
