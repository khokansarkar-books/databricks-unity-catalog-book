-- Mastering Databricks Unity Catalog | Chapter 10: OpenSharing and Secure Data Collaboration | 10.7 Practical OpenSharing Implementation | Step 3: Create the Recipients

CREATE RECIPIENT acme_supplier_co
  USING ID 'aws:us-west-2:19a84bee-54bc-43a2-87de-023d0ec16016';

CREATE RECIPIENT external_auditor
  COMMENT 'Open sharing. Token lifetime 30 days.';

DESCRIBE RECIPIENT external_auditor;  -- returns the activation link
