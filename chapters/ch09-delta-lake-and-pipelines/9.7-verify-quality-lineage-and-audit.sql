-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.7 End-to-End Pipeline Example | Step 7: Verify Quality, Lineage, and Audit

SELECT timestamp, details:flow_progress.data_quality.expectations
FROM event_log(TABLE(retail_prod.silver.orders))
WHERE event_type = 'flow_progress'
ORDER BY timestamp DESC;
