-- Mastering Databricks Unity Catalog | Chapter 4: Storage Management and Data Objects | 4.2 Storage Credentials and External Locations | Read-Only Locations

CREATE EXTERNAL LOCATION partner_landing
  URL 's3://acme-partner-feeds/'
  WITH (STORAGE CREDENTIAL partner_cred)
  COMMENT 'Read-only partner feeds';

GRANT CREATE EXTERNAL TABLE ON EXTERNAL LOCATION partner_landing
  TO `data-engineers`;
