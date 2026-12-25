# Mastering Databricks Unity Catalog | Chapter 11: Lakehouse Federation and External Data Sources | 11.2 Connections and Foreign Catalogs | Credentials as Unity Catalog Secrets
# FRAGMENT: one line inside a notebook. It does not run on its own.

password = dbutils.secrets.get(catalog="retail_prod",
                               schema="integrations",
                               key="orders_pg_password")
