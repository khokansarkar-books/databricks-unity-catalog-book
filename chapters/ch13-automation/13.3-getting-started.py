# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.3 Python SDK | Getting Started

from databricks.sdk import WorkspaceClient

w = WorkspaceClient()   # credentials from environment or profile

for c in w.catalogs.list():
    print(c.name, c.owner, c.comment)
