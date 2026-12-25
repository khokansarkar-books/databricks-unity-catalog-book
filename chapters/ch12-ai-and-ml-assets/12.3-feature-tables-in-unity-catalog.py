# Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.3 Feature Governance | Feature Tables in Unity Catalog

from databricks.feature_engineering import FeatureEngineeringClient
fe = FeatureEngineeringClient()

fe.create_table(
    name="retail_prod.features.customer_activity",
    primary_keys=["customer_id"],
    timestamp_keys=["as_of_date"],
    df=customer_activity_df,
    description="Daily customer activity features. Owner: growth-ml.")
