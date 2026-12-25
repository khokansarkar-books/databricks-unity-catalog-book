-- Mastering Databricks Unity Catalog | Chapter 11: Lakehouse Federation and External Data Sources | 11.2 Connections and Foreign Catalogs | Foreign Catalogs

CREATE FOREIGN CATALOG orders_ext
USING CONNECTION orders_pg
OPTIONS (database 'orders');

COMMENT ON CATALOG orders_ext IS
  'Read-only federation of the operational orders database.';
  -- Owner: order-platform team
