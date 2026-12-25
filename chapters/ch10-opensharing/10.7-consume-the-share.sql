-- Mastering Databricks Unity Catalog | Chapter 10: OpenSharing and Secure Data Collaboration | 10.7 Practical OpenSharing Implementation | Step 5: Consume the Share

-- Supplier (D2D recipient)
CREATE CATALOG acme_sales USING SHARE acme_retail.supplier_sales;
GRANT USE CATALOG, USE SCHEMA, SELECT ON CATALOG acme_sales
  TO `category-analysts`;

# Auditor (open recipient, Python)
import delta_sharing
url = "config.share#auditor_summary.summary.monthly_totals"
df = delta_sharing.load_as_pandas(url)
