# Mastering Databricks Unity Catalog | Chapter 14: Migrating from Hive Metastore to Unity Catalog | 14.5 Storage and Pipeline Migration | Updating Code
# FRAGMENT: before-and-after lines from a notebook. It does not run on its own.

# Before
df = spark.read.json("/mnt/raw/orders/")
df.write.saveAsTable("retail_bronze.orders_raw")

# After
df = spark.read.json("/Volumes/retail_prod/bronze/landing/orders/")
df.write.saveAsTable("retail_prod.bronze.orders_raw")
