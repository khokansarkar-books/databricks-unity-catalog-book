#!/usr/bin/env bash
# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.2 Databricks CLI | Unity Catalog Commands

databricks catalogs list
databricks catalogs create retail_test --comment "Retail test environment"
databricks schemas create bronze retail_test
databricks tables list retail_prod silver --output json

databricks grants get catalog retail_prod
databricks grants update catalog retail_test --json '{
  "changes": [{"principal": "retail-engineers",
               "add": ["USE_CATALOG", "CREATE_SCHEMA"]}]}'
