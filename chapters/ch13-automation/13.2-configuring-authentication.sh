#!/usr/bin/env bash
# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.2 Databricks CLI | Configuring Authentication

# Interactive login for an administrator
databricks auth login --host https://adb-1234567890.12.azuredatabricks.net

# Confirm the identity in use
databricks current-user me
