-- Mastering Databricks Unity Catalog | Chapter 16: Security Hardening, Monitoring, and Production Best Practices | 16.4 Data Exfiltration Controls | Detection

-- Queries that returned very large results in the last 24 hours
SELECT q.executed_by, q.statement_text, q.produced_rows
FROM system.query.history q
WHERE q.start_time >= current_timestamp() - INTERVAL 1 DAY
  AND q.produced_rows > 100000
ORDER BY q.produced_rows DESC
LIMIT 20;
