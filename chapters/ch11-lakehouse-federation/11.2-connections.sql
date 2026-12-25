-- Mastering Databricks Unity Catalog | Chapter 11: Lakehouse Federation and External Data Sources | 11.2 Connections and Foreign Catalogs | Connections

CREATE CONNECTION orders_pg TYPE postgresql
OPTIONS (
  host 'orders-db.internal.acme.com',
  port '5432',
  user secret('federation', 'orders_pg_user'),
  password secret('federation', 'orders_pg_password')
);
