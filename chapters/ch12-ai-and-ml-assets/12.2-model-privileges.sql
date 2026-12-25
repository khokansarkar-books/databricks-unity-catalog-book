-- Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.2 Model Registration and Permissions | Model Privileges

GRANT USE CATALOG ON CATALOG retail_prod TO `data-scientists`;
GRANT USE SCHEMA, CREATE MODEL ON SCHEMA retail_prod.ml
  TO `data-scientists`;

-- Production jobs and endpoints can load, but not change, the model
GRANT EXECUTE ON MODEL retail_prod.ml.churn_model
  TO `retail-ml-serving-sp`;

ALTER MODEL retail_prod.ml.churn_model OWNER TO `ml-platform-admins`;
