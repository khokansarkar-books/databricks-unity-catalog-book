-- Mastering Databricks Unity Catalog | Chapter 10: OpenSharing and Secure Data Collaboration | 10.3 Open vs Databricks-to-Databricks Sharing | Databricks-to-Databricks Sharing

-- Recipient: find the sharing identifier
SELECT CURRENT_METASTORE();

-- Provider: create a D2D recipient
CREATE RECIPIENT acme_supplier_co
  USING ID 'aws:us-west-2:19a84bee-54bc-43a2-87de-023d0ec16016'
  COMMENT 'Supplier analytics team, D2D';
