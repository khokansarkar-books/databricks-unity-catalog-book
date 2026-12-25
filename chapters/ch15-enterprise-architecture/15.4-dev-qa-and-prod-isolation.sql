-- Mastering Databricks Unity Catalog | Chapter 15: Enterprise Unity Catalog Architecture and Design Patterns | 15.4 Dev, QA, and Prod Isolation

-- Catalog per environment, each with its own managed storage
CREATE CATALOG retail_qa   MANAGED LOCATION 's3://acme-retail-uc/qa';

-- Bind production to production workspaces only
ALTER CATALOG retail_prod SET ISOLATION MODE ISOLATED;
