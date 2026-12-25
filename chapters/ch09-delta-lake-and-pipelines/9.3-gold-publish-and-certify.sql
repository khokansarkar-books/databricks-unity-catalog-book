-- Mastering Databricks Unity Catalog | Chapter 9: Unity Catalog with Delta Lake and Data Pipelines | 9.3 Bronze, Silver, and Gold Governance | Gold: Publish and Certify

-- Bronze: engineers read, the pipeline writes
GRANT USE SCHEMA, SELECT ON SCHEMA retail_prod.bronze
  TO `retail-engineers`;

-- Silver: engineering and data science read
GRANT USE SCHEMA, SELECT ON SCHEMA retail_prod.silver
  TO `retail-engineers`, `retail-data-science`;

-- Gold: business consumers read
GRANT USE SCHEMA, SELECT ON SCHEMA retail_prod.gold TO `retail-analysts`;

-- Everyone who reads any layer needs to use the catalog
GRANT USE CATALOG ON CATALOG retail_prod
  TO `retail-engineers`, `retail-data-science`, `retail-analysts`;
