-- Mastering Databricks Unity Catalog | Chapter 8: Auditing, Compliance, and Data Quality | 8.4 Data Quality Monitoring | Detect: Pipeline Expectations

CREATE OR REFRESH STREAMING TABLE silver_orders (
  CONSTRAINT valid_customer EXPECT (customer_id IS NOT NULL)
    ON VIOLATION DROP ROW,
  CONSTRAINT valid_amount EXPECT (net_amount >= 0)
)
AS SELECT * FROM STREAM(acme_prod.sales.bronze_orders);
