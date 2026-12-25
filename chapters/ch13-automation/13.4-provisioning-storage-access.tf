# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.4 Terraform Provisioning | Provisioning Storage Access

resource "databricks_storage_credential" "retail" {
  name = "retail-uc-credential"
  aws_iam_role {
    role_arn = var.retail_uc_role_arn
  }
  comment = "Managed by Terraform"
}

resource "databricks_external_location" "retail_prod" {
  name            = "retail-prod-location"
  url             = "s3://acme-retail-uc/prod"
  credential_name = databricks_storage_credential.retail.name
}
