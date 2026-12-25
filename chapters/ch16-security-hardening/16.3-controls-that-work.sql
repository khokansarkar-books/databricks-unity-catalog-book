-- Mastering Databricks Unity Catalog | Chapter 16: Security Hardening, Monitoring, and Production Best Practices | 16.3 Privilege Escalation Prevention | Controls That Work

-- Grants of powerful privileges in the last 7 days
SELECT event_time, user_identity.email, request_params
FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND action_name = 'updatePermissions'
  AND (request_params.changes ILIKE '%ALL_PRIVILEGES%'
       OR request_params.changes ILIKE '%MANAGE%')
  AND event_date >= current_date() - INTERVAL 7 DAYS;
