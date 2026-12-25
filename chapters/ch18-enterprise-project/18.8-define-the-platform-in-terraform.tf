# Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.8 Automate Deployment with Terraform | Step 13: Define the Platform in Terraform
# FRAGMENT: calls the module in 13.5. It does not run on its own.

module "sales" {
  source       = "./modules/domain_catalog"
  domain       = "sales"
  environments = ["dev", "prod"]
  owner_group  = "sales-data-owners"
  storage_root = "s3://acme-retail-uc"
  schemas      = ["bronze", "silver", "gold", "products"]
}

resource "databricks_grants" "sales_products" {
  schema = "sales_prod.products"
  grant {
    principal  = "retail-analysts"
    privileges = ["USE_SCHEMA", "SELECT"]
  }
}
