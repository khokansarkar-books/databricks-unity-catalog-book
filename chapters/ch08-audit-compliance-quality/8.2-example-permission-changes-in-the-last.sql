-- Mastering Databricks Unity Catalog | Chapter 8: Auditing, Compliance, and Data Quality | 8.2 Access Monitoring | Example: Permission Changes in the Last Day

SELECT event_time, user_identity.email AS changed_by,
       request_params.securable_full_name AS object,
       request_params.changes AS changes
FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND action_name = 'updatePermissions'
  AND event_time >= current_timestamp() - INTERVAL 1 DAY;
