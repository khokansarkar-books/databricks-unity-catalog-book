-- Acme Retail | Step 9 and Step 10 (section 18.6): lineage and audit
--
-- Lineage appears in system tables some minutes after the pipeline runs.
-- Reading system.access needs SELECT on those system tables (Chapter 8).

-- Step 9: where the certified product comes from
SELECT source_table_full_name, target_table_full_name, event_time
FROM system.access.table_lineage
WHERE target_table_full_name = 'sales_prod.products.regional_sales'
ORDER BY event_time DESC;

-- Step 10: keep a governed copy of Unity Catalog audit events.
-- Schedule the INSERT as a daily job after the first run.
CREATE TABLE IF NOT EXISTS shared_prod.governance.uc_audit
AS SELECT * FROM system.access.audit WHERE 1 = 0;

INSERT INTO shared_prod.governance.uc_audit
SELECT * FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND event_date = current_date() - INTERVAL 1 DAY;
