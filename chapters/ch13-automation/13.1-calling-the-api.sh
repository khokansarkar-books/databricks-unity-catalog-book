#!/usr/bin/env bash
# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.1 Unity Catalog REST APIs | Calling the API

API="$DATABRICKS_HOST/api/2.1/unity-catalog"

# Read current grants
curl -s -H "Authorization: Bearer $TOKEN" \
  "$API/permissions/catalog/retail_prod"

# Add privileges for a group
curl -s -X PATCH -H "Authorization: Bearer $TOKEN" \
  "$API/permissions/catalog/retail_prod" \
  -d '{"changes": [{"principal": "retail-analysts",
                   "add": ["USE_CATALOG", "BROWSE"]}]}'
