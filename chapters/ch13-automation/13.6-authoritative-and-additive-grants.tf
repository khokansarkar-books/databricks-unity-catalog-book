# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.6 Automated Permission Management | Authoritative and Additive Grants

resource "databricks_grants" "retail_prod_gold" {
  schema = "retail_prod.gold"
  grant {
    principal  = "retail-analysts"
    privileges = ["USE_SCHEMA", "SELECT"]
  }
  grant {
    principal  = "retail-pipeline-sp"
    privileges = ["USE_SCHEMA", "SELECT", "MODIFY", "CREATE_TABLE"]
  }
}

resource "databricks_grants" "retail_prod_location" {
  external_location = databricks_external_location.retail_prod.id
  grant {
    principal  = "platform-engineers"
    privileges = ["CREATE_MANAGED_STORAGE", "READ_FILES"]
  }
}
