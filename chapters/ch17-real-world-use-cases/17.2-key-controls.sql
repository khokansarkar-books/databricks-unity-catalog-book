-- Mastering Databricks Unity Catalog | Chapter 17: Real-World Enterprise Use Cases and Architecture Decisions | 17.2 Healthcare and Sensitive Data | Key Controls

-- Every access to PHI-tagged tables in the last 30 days
SELECT a.event_time, a.user_identity.email,
       a.request_params.full_name_arg AS table_name
FROM system.access.audit a
JOIN system.information_schema.table_tags t
  ON a.request_params.full_name_arg =
     concat_ws('.', t.catalog_name, t.schema_name, t.table_name)
WHERE t.tag_name = 'phi'
  AND a.event_date >= current_date() - INTERVAL 30 DAYS;
