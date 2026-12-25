-- Mastering Databricks Unity Catalog | Chapter 7: Metadata Management, Data Discovery, and Lineage | 7.3 Data Discovery and Classification | Metric Views

CREATE OR REPLACE VIEW sales_prod.reporting.revenue_metrics
WITH METRICS
LANGUAGE YAML
AS $$
version: 1.1
comment: "Revenue KPIs for regional sales reporting"
source: sales_prod.gold.daily_sales
dimensions:
  - name: region
    expr: region
  - name: sale_month
    expr: date_trunc('MONTH', sale_date)
measures:
  - name: total_revenue
    expr: SUM(revenue)
  - name: order_count
    expr: SUM(orders)
$$;

GRANT SELECT ON VIEW sales_prod.reporting.revenue_metrics
  TO `retail-analysts`;

SELECT region, MEASURE(total_revenue) AS revenue
FROM sales_prod.reporting.revenue_metrics
GROUP BY region;
