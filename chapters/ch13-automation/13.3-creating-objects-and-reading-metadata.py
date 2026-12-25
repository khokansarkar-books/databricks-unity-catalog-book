# Mastering Databricks Unity Catalog | Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform | 13.3 Python SDK | Creating Objects and Reading Metadata
# FRAGMENT: uses `w` from the previous listing. It does not run on its own.

cat = w.catalogs.create(name="retail_test",
                        comment="Retail test environment")

for layer in ["bronze", "silver", "gold"]:
    w.schemas.create(name=layer, catalog_name=cat.name,
                     comment=f"{layer.title()} layer")

tables = w.tables.list(catalog_name="retail_prod", schema_name="gold")
undocumented = [t.full_name for t in tables if not t.comment]
print("Tables without comments:", undocumented)
