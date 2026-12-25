# Acme Retail | Platform as code (section 18.8)
#
# The Terraform route to the same catalogs, schemas and grants that
# sql/02_catalogs.sql and sql/03_grants.sql create by hand. Use one route
# or the other: if the catalogs already exist, import them first
# (section 13.5) or Terraform will fail to create them.
#
#   export DATABRICKS_HOST=https://<your-workspace-host>
#   export DATABRICKS_CLIENT_ID=<governance-deploy-sp application id>
#   export DATABRICKS_CLIENT_SECRET=<its OAuth secret>   # never commit this
#   terraform init && terraform plan
#
# Note: the module places the catalogs at <storage_root>/<env>
# (s3://acme-retail-uc/dev and s3://acme-retail-uc/prod). An external
# location must cover that path, as in sql/01_storage.sql.

terraform {
  required_providers {
    databricks = {
      source = "databricks/databricks"
    }
  }
}

provider "databricks" {}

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
