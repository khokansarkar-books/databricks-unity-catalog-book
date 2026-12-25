# Acme Retail | Reusable domain catalog module (section 13.5, used in section 18.8)
#
# One catalog per environment, named <domain>_<env>, with the listed schemas.
# isolation_mode = "ISOLATED" makes each catalog visible only in workspaces
# bound to it: add databricks_workspace_binding resources (Chapter 15) or
# bind the catalogs in Catalog Explorer after the first apply.

variable "domain"       { type = string }
variable "environments" { type = list(string) }  # ["dev", "prod"]
variable "owner_group"  { type = string }
variable "storage_root" { type = string }
variable "schemas" {
  type    = list(string)
  default = ["bronze", "silver", "gold"]
}

resource "databricks_catalog" "this" {
  for_each       = toset(var.environments)
  name           = "${var.domain}_${each.key}"
  storage_root   = "${var.storage_root}/${each.key}"
  owner          = var.owner_group
  isolation_mode = "ISOLATED"
  comment        = "${var.domain} data, ${each.key}. Managed by Terraform."
  properties     = { domain = var.domain, environment = each.key }
}

locals {
  layers = { for pair in setproduct(var.environments,
             var.schemas) :
             "${pair[0]}.${pair[1]}" => pair }
}

resource "databricks_schema" "layer" {
  for_each     = local.layers
  catalog_name = databricks_catalog.this[each.value[0]].name
  name         = each.value[1]
  owner        = var.owner_group
}
