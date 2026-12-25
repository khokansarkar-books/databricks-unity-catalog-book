-- Mastering Databricks Unity Catalog | Chapter 7: Metadata Management, Data Discovery, and Lineage | 7.4 Table and Column Lineage | An Example

CREATE OR REPLACE TABLE acme_prod.sales.daily_revenue AS
SELECT o.order_date, c.region,
       SUM(o.net_amount) AS revenue
FROM acme_prod.sales.orders o
JOIN acme_prod.crm.customers c ON o.customer_id = c.customer_id
GROUP BY o.order_date, c.region;
