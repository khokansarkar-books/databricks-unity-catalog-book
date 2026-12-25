# Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.5 Lakeflow Spark Declarative Pipelines | Defining a Pipeline

# Python
from pyspark import pipelines as dp

@dp.table(name="retail_prod.bronze.orders_raw")
def orders_raw():
    return (spark.readStream.format("cloudFiles")
            .option("cloudFiles.format", "json")
            .load("/Volumes/retail_prod/bronze/raw_files/orders/"))
