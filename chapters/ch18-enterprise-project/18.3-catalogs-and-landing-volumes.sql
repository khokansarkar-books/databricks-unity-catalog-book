-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.3 Configure Storage and Identities | Step 3: Catalogs and Landing Volumes

CREATE CATALOG sales_prod
  MANAGED LOCATION 's3://acme-retail-uc-prod/sales'
  COMMENT 'Sales domain, production';
ALTER CATALOG sales_prod OWNER TO `sales-data-owners`;

CREATE SCHEMA sales_prod.bronze;
CREATE SCHEMA sales_prod.silver;
CREATE SCHEMA sales_prod.gold;
CREATE SCHEMA sales_prod.products;

CREATE VOLUME sales_prod.bronze.landing
  COMMENT 'Daily POS and web order files';
