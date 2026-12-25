# Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.2 Model Registration and Permissions | Registering a Model

import mlflow
mlflow.set_registry_uri("databricks-uc")

train_df = spark.table("retail_prod.gold.customer_features")
dataset = mlflow.data.from_spark(train_df,
    table_name="retail_prod.gold.customer_features")

with mlflow.start_run():
    mlflow.log_input(dataset, context="training")
    model = train_churn_model(train_df)
    mlflow.sklearn.log_model(
        model, name="model",
        input_example=sample_input,
        registered_model_name="retail_prod.ml.churn_model")
