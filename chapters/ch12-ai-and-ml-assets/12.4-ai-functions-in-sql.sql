-- Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.4 Functions and AI Assets | AI Functions in SQL

SELECT ticket_id,
       ai_classify(body, ARRAY('billing', 'delivery', 'returns')) AS topic
FROM retail_prod.silver.support_tickets
WHERE created_date = current_date();
