# Errata and differences from the book

## Corrections to the January 2027 edition

These were found while building this repository and corrected in the book on 26 December 2026. Copies bought earlier may still show the original listings. The files in `chapters/` match the corrected book, and the project in `acme-retail/` includes the fixes.

| Section | Listing | Issue in earlier copies | Correction |
| --- | --- | --- | --- |
| 13.5 | Reusable Terraform module | `Properties` is capitalised, so Terraform rejects the attribute | `properties` |
| 13.5, 18.8 | Module and its use in Chapter 18 | The module creates fixed Bronze, Silver and Gold schemas, but section 18.8 passes a `schemas` list that the module does not declare | `schemas` variable added, with Bronze, Silver and Gold as the default |
| 18.4 | Step 4, role-based grants | Store managers have no grant on `sales_prod.products`, so the regional test in 18.9 fails with a permission error instead of returning their region. The pipeline is granted only the bronze schema | Grants for `store-managers` added; a note to repeat the pipeline grant for silver, gold and products |
| 18.4, 18.5 | Step 5, row filter; Step 8, `regional_sales` | The filter is attached with `ALTER TABLE ... SET ROW FILTER` after the first refresh, but a row filter on a materialized view is set in its `CREATE` statement. The `region_access` table is used but never created | `region_access` created with two sample mappings; `WITH ROW FILTER` added to `CREATE OR REFRESH MATERIALIZED VIEW sales_prod.products.regional_sales` |
| 8.1, 9.1, 9.7, 10.2, 13.7, 14.5, 14.7, 15.4, 16.2, 16.3, 17.1, 17.2, 17.3 | One listing in each, straight after a bulleted or numbered list | In the January 2027 Kindle and paperback files first uploaded, these 13 listings were shown as plain text inside the list instead of as code (in 14.5, `# After` even appeared as a heading). The code itself was unchanged | Shown as code blocks |

## Corrections made for the January 2027 edition

Readers of the 2026 edition may see these in their copies. The January 2027 edition and `chapters/` already have them.

- Python, Terraform and CLI listings whose first word was capitalised by the word processor: `Import`, `From`, `Resource`, `Variable` and `Databricks catalogs list` (sections 12.2, 12.3, 13.2–13.6)
- `CURRENT_RECIPIENT(\'supplier_id\')` with escaped quotes (section 10.6)
- Curly quotes in code, and en dashes in place of `--` before CLI flags
- Delta Sharing is now OpenSharing (renamed 10 June 2026). The SQL (`CREATE SHARE`, `CREATE RECIPIENT`) is unchanged

## Added to complete the project

The book describes these but does not print them:

- Account groups for every role, created next to the two printed service principals (`scripts/01_identities.sh`)
- The `customer_prod`, `supply_prod` and `shared_prod` catalogs from the layout in section 18.2. The book prints only `sales_prod`
- A 10-row sample `customer_prod.products.customer_360` table, so the ABAC policy in Step 6 has something to mask
- Pipeline grants on silver, gold and products; `EXECUTE` on the row filter function; analyst access to `customer_prod.products`
- Sample order files (600 rows over three days, six of them invalid) and the script that made them
- A bundle (`databricks.yml`) for the pipeline, with the event log setting from section 18.5
- A Terraform provider block and notes for the root module in section 18.8
- Expected row counts in `sql/08_validation.sql`, and an offline check in `tests/check_sample_counts.py`
- `sql/07_opensharing.sql` includes, commented out, the per-supplier view with `CURRENT_RECIPIENT` that section 18.7 refers to

## Points to know

- Section 18.3 puts production storage in `s3://acme-retail-uc-prod/`, while the Terraform in section 18.8 uses `s3://acme-retail-uc/<env>`, as in Chapter 13. They are two routes to the same platform: use one or the other, each with an external location that covers its path.
- `isolation_mode = "ISOLATED"` in the module hides the catalogs from workspaces they are not bound to. The book covers bindings in Chapter 15; the module does not create them.
- The dev target of the bundle writes to `sales_prod`, as printed. Use a sandbox metastore.

## Not included

- The `*_dev` catalogs from section 18.2 (create them the same way if you want them)
- Azure and Google Cloud versions of the storage step. They are in `chapters/ch03-setup`
- Unity Gateway, model and AI asset governance (Chapter 12): the printed listings are in `chapters/ch12-ai-and-ml-assets`

## What has been tested

- The sample data gives the counts in the README when the silver, gold and product logic is run on DuckDB (`tests/check_sample_counts.py`)
- Every complete Python listing compiles, and every Terraform file parses as valid HCL

The project has **not yet been run in a Databricks workspace**. The SQL, grants, ABAC policy, pipeline, bundle, sharing and Terraform still need that check.
