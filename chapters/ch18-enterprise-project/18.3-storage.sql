-- Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.3 Configure Storage and Identities | Step 2: Storage

CREATE STORAGE CREDENTIAL acme_prod_cred
  WITH (AWS_IAM_ROLE = 'arn:aws:iam::111122223333:role/acme-uc-prod')
  COMMENT 'Production managed storage';

CREATE EXTERNAL LOCATION acme_prod_loc
  URL 's3://acme-retail-uc-prod/'
  WITH (STORAGE CREDENTIAL acme_prod_cred);

GRANT CREATE MANAGED STORAGE ON EXTERNAL LOCATION acme_prod_loc
  TO `platform-admins`;
