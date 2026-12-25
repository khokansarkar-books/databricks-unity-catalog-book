# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.5 Automated Catalog and Schema Creation | Importing Existing Objects
# FRAGMENT: an import block for the module in 13.5. It does not run on its own.

import {
  to = module.retail.databricks_catalog.this["prod"]
  id = "retail_prod"
}
