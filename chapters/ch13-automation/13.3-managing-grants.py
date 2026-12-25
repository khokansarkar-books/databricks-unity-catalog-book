# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.3 Python SDK | Managing Grants

from databricks.sdk.service.catalog import PermissionsChange, Privilege

w.grants.update(
    securable_type="schema",
    full_name="retail_prod.gold",
    changes=[PermissionsChange(
        principal="retail-analysts",
        add=[Privilege.USE_SCHEMA, Privilege.SELECT])])

eff = w.grants.get_effective(securable_type="schema",
                             full_name="retail_prod.gold",
                             principal="retail-analysts")
