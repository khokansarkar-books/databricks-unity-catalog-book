-- Mastering Databricks Unity Catalog | Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP | 3.3 Metastore Administration | Delegating Privileges

GRANT CREATE CATALOG ON METASTORE TO `platform-engineers`;
GRANT CREATE EXTERNAL LOCATION ON METASTORE TO `storage-admins`;
