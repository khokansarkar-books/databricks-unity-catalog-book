-- Mastering Databricks Unity Catalog | Chapter 16: Security Hardening, Monitoring, and Production Best Practices | 16.5 Operational Monitoring | Alerts and Runbooks

-- Alert: permission denials spiking for a single user
SELECT user_identity.email, COUNT(*) AS denials
FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND response.status_code = 403
  AND event_time >= current_timestamp() - INTERVAL 1 HOUR
GROUP BY user_identity.email
HAVING COUNT(*) > 50;
