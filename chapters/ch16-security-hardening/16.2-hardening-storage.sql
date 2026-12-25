-- Mastering Databricks Unity Catalog | Chapter 16: Security Hardening, Monitoring, and Production Best Practices | 16.2 Credential and Storage Security | Hardening Storage

-- Who can use each external location?
SHOW GRANTS ON EXTERNAL LOCATION `retail-prod-location`;

-- Make an archive location read-only
ALTER EXTERNAL LOCATION `retail-archive-location` SET READ ONLY;
