-- Mastering Databricks Unity Catalog | Chapter 2: Unity Catalog Architecture and Core Components | 2.7 Unity Catalog Architecture Walkthrough

SELECT region, SUM(amount) AS revenue
FROM sales_prod.orders.order_lines
GROUP BY region;
