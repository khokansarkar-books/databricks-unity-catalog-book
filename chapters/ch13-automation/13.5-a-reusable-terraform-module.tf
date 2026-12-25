# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.5 Automated Catalog and Schema Creation | A Reusable Terraform Module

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
