-- Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.4 Functions and AI Assets | Unity Catalog Functions

CREATE OR REPLACE FUNCTION retail_prod.ai_tools.get_order_status(
  order_id STRING COMMENT 'The order identifier')
RETURNS TABLE (order_id STRING, status STRING, updated_at TIMESTAMP)
COMMENT 'Returns the current status of one order.'
RETURN SELECT order_id, status, updated_at
       FROM retail_prod.silver.orders o
       WHERE o.order_id = get_order_status.order_id;

GRANT EXECUTE ON FUNCTION retail_prod.ai_tools.get_order_status
  TO `support-agent-sp`;
