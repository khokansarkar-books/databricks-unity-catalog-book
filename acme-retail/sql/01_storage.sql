-- Acme Retail | Step 2 (section 18.3): storage credential and external location
--
-- AWS, as printed in the book. Replace the IAM role ARN and the bucket with
-- your own (Chapter 3 shows the Azure and Google Cloud versions).
--
-- Skip this file if your metastore has default storage: then remove the
-- MANAGED LOCATION lines in 02_catalogs.sql as well.
-- Run as a metastore admin, or a user with CREATE STORAGE CREDENTIAL and
-- CREATE EXTERNAL LOCATION on the metastore.

CREATE STORAGE CREDENTIAL acme_prod_cred
  WITH (AWS_IAM_ROLE = 'arn:aws:iam::111122223333:role/acme-uc-prod')
  COMMENT 'Production managed storage';

CREATE EXTERNAL LOCATION acme_prod_loc
  URL 's3://acme-retail-uc-prod/'
  WITH (STORAGE CREDENTIAL acme_prod_cred);

GRANT CREATE MANAGED STORAGE ON EXTERNAL LOCATION acme_prod_loc
  TO `platform-admins`;
