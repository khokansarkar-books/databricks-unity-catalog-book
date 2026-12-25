-- Mastering Databricks Unity Catalog | Chapter 4: Storage Management and Data Objects | 4.4 Managed and External Volumes | External Volumes

CREATE EXTERNAL VOLUME retail_prod.partner.images
  LOCATION 's3://acme-partner-feeds/images/';
