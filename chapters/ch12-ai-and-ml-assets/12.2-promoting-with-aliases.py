# Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.2 Model Registration and Permissions | Promoting with Aliases

from mlflow import MLflowClient
client = MLflowClient()
client.set_registered_model_alias(
    "retail_prod.ml.churn_model", "champion", version=7)

model = mlflow.pyfunc.load_model(
    "models:/retail_prod.ml.churn_model@champion")
