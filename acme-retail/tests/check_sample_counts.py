"""Check the expected row counts in README.md against the sample files.

Runs the silver, gold and product logic from Chapter 18 on DuckDB, so it
needs no Databricks connection:

    pip install duckdb
    python tests/check_sample_counts.py
"""
from pathlib import Path

import duckdb

HERE = Path(__file__).resolve().parent.parent
# The same numbers are in README.md and sql/08_validation.sql
EXPECTED = {
    "bronze.orders_raw": 600,
    "silver.orders": 594,
    "gold.daily_sales": 174,
    "products.regional_sales": 12,
    "products.regional_sales (South only)": 3,
    "products.supplier_weekly_sales (SUP-2207)": 3,
}

c = duckdb.connect()
c.execute(f"""
CREATE TABLE orders_raw AS SELECT * FROM read_json('{HERE}/data/orders/*.json',
  format = 'newline_delimited',
  columns = {{'order_id': 'VARCHAR', 'customer_id': 'VARCHAR', 'store_id': 'VARCHAR',
             'region': 'VARCHAR', 'product_id': 'VARCHAR', 'supplier_id': 'VARCHAR',
             'amount': 'DOUBLE', 'order_ts': 'VARCHAR'}})""")
# Silver: the two expectations drop rows (ON VIOLATION DROP ROW)
c.execute("""CREATE TABLE orders AS
SELECT order_id, customer_id, store_id, region, product_id, supplier_id,
       CAST(amount AS DECIMAL(12,2)) AS amount, CAST(order_ts AS TIMESTAMP) AS order_ts
FROM orders_raw WHERE order_id IS NOT NULL AND amount > 0""")
c.execute("""CREATE TABLE daily_sales AS
SELECT CAST(order_ts AS DATE) AS sale_date, store_id, region, product_id, supplier_id,
       SUM(amount) AS revenue, COUNT(*) AS orders
FROM orders GROUP BY ALL""")
c.execute("""CREATE TABLE regional_sales AS
SELECT sale_date, region, SUM(revenue) AS revenue FROM daily_sales GROUP BY ALL""")
c.execute("""CREATE TABLE supplier_weekly_sales AS
SELECT supplier_id, product_id, date_trunc('week', sale_date) AS "week",
       SUM(revenue) AS revenue, SUM(orders) AS orders
FROM daily_sales GROUP BY ALL""")

one = lambda q: c.execute(q).fetchone()[0]
actual = {
    "bronze.orders_raw": one("SELECT COUNT(*) FROM orders_raw"),
    "silver.orders": one("SELECT COUNT(*) FROM orders"),
    "gold.daily_sales": one("SELECT COUNT(*) FROM daily_sales"),
    "products.regional_sales": one("SELECT COUNT(*) FROM regional_sales"),
    "products.regional_sales (South only)": one("SELECT COUNT(*) FROM regional_sales WHERE region = 'South'"),
    "products.supplier_weekly_sales (SUP-2207)": one("SELECT COUNT(*) FROM supplier_weekly_sales WHERE supplier_id = 'SUP-2207'"),
}
failed = 0
for k, want in EXPECTED.items():
    ok = actual[k] == want
    failed += not ok
    print(f"{'ok  ' if ok else 'FAIL'} {k:45} expected {want:>4}, got {actual[k]:>4}")
raise SystemExit(1 if failed else 0)
