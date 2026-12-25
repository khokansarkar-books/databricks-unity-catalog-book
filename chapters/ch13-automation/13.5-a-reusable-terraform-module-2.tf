# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.5 Automated Catalog and Schema Creation | A Reusable Terraform Module
# FRAGMENT: calls the module in 13.5. It does not run on its own.

module "retail" {
  source       = "./modules/domain_catalog"
  domain       = "retail"
  environments = ["dev", "prod"]
  owner_group  = "retail-data-owners"
  storage_root = "s3://acme-retail-uc"
}
