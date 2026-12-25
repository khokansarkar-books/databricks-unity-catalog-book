# Acme Retail: a governed platform on Unity Catalog

The Chapter 18 project from *Mastering Databricks Unity Catalog*, assembled so you can run it from start to finish. Each file says which step and section of the book it comes from. Where this project adds something the book does not print, the file says so, and [`ERRATA.md`](../ERRATA.md) lists it.

## Files

| Order | File | Book | What it does |
| --- | --- | --- | --- |
| 1 | [`scripts/01_identities.sh`](scripts/01_identities.sh) | 18.3, Step 2 | Service principals `retail-pipeline-sp` and `governance-deploy-sp`, and the account groups |
| 2 | [`sql/01_storage.sql`](sql/01_storage.sql) | 18.3, Step 2 | Storage credential and external location (AWS) |
| 3 | [`sql/02_catalogs.sql`](sql/02_catalogs.sql) | 18.2–18.3, Steps 1 and 3 | Catalogs, schemas and the landing volume |
| 4 | [`sql/03_grants.sql`](sql/03_grants.sql) | 18.4, Step 4 | Role-based grants |
| 5 | [`sql/04_row_filter.sql`](sql/04_row_filter.sql) | 18.4, Step 5 | Region mapping table and row filter function |
| 6 | [`sql/05_customer_pii.sql`](sql/05_customer_pii.sql) | 18.4, Step 6 | Sample `customer_360` table, PII tag and ABAC masking policy |
| 7 | [`scripts/02_upload_sample_data.sh`](scripts/02_upload_sample_data.sh) | 18.5 | Copies the sample order files to the landing volume |
| 8 | [`databricks.yml`](databricks.yml) and [`pipeline/orders_pipeline.sql`](pipeline/orders_pipeline.sql) | 18.5, Steps 7 and 8 | The medallion pipeline |
| 9 | [`sql/06_lineage_audit.sql`](sql/06_lineage_audit.sql) | 18.6, Steps 9 and 10 | Lineage query and audit copy |
| 10 | [`sql/07_opensharing.sql`](sql/07_opensharing.sql) | 18.7, Steps 11 and 12 | Shared view, share and recipient for Northwind Foods |
| 11 | [`sql/08_validation.sql`](sql/08_validation.sql) | 18.9, Step 14 | Row counts and access tests |
| – | [`terraform/`](terraform) | 13.5 and 18.8, Step 13 | The same catalogs and grants as code: an alternative to files 3 and 4 |
| – | [`sql/99_cleanup.sql`](sql/99_cleanup.sql) | | Drops everything |

## Step by step

**1. Identities.** Sign in to your account with the CLI as an account admin and run:

```bash
PROFILE=<account-profile> ./scripts/01_identities.sh
```

Then assign the groups and both service principals to your workspace. Create three test users if you can: one in `retail-analysts`, one in `store-managers` and `store-managers-south`, and one in neither group.

**2. Storage.** Edit the IAM role ARN and bucket in `sql/01_storage.sql` and run it in a SQL editor. If your metastore has default storage, skip it and delete the `MANAGED LOCATION` lines from `sql/02_catalogs.sql`.

**3. Catalogs and access.** Run `sql/02_catalogs.sql`, `sql/03_grants.sql`, `sql/04_row_filter.sql` and `sql/05_customer_pii.sql`, in that order. Before the last one, create the governed tag `classification` with the allowed value `pii` (Catalog Explorer > Govern > Governed tags).

**4. Sample data.** Three days of orders, 600 rows, with six bad rows for the expectations to drop:

```bash
PROFILE=<workspace-profile> ./scripts/02_upload_sample_data.sh
```

**5. Pipeline.** Replace `<your-workspace-host>` in `databricks.yml`, then:

```bash
databricks bundle validate -t dev
databricks bundle deploy -t dev
databricks bundle run -t dev acme_retail_orders
```

In development the pipeline runs as you. The `prod` target runs it as `retail-pipeline-sp`: set its application ID first. If you prefer not to use a bundle, run the four statements in `pipeline/orders_pipeline.sql` in a SQL editor on a serverless SQL warehouse.

**6. Lineage, audit and sharing.** Run `sql/06_lineage_audit.sql` (lineage can take a few minutes to appear) and `sql/07_opensharing.sql`. `CREATE RECIPIENT` returns an activation link for the supplier; you do not need to use it.

**7. Check.** Run part 1 of `sql/08_validation.sql`; every row should say `ok`. Then run each part 2 query as the user named in its comment.

| Table | Expected rows |
| --- | --- |
| `sales_prod.bronze.orders_raw` | 600 |
| `sales_prod.silver.orders` | 594 |
| `sales_prod.gold.daily_sales` | 174 |
| `sales_prod.products.regional_sales` | 12, or 3 for a South store manager |
| `sales_prod.products.supplier_weekly_sales`, `SUP-2207` | 3 |

The counts are checked offline, without Databricks, by `tests/check_sample_counts.py`:

```bash
pip install duckdb
python tests/check_sample_counts.py
```

## Terraform instead of SQL

[`terraform/`](terraform) creates the sales catalogs (dev and prod), their schemas and the analyst grant on `sales_prod.products`, using the module from section 13.5. Use it on a metastore where `sales_prod` does not exist yet, or import the existing catalog first (section 13.5). The module places the catalogs at `s3://acme-retail-uc/<env>`, which needs its own external location, and sets `isolation_mode = "ISOLATED"`, so bind the catalogs to your workspace before you use them.

```bash
cd terraform
terraform init
terraform plan
```

## Clean up

```bash
databricks bundle destroy -t dev
```

Then run `sql/99_cleanup.sql`. It permanently drops `sales_prod`, `customer_prod`, `supply_prod` and `shared_prod`, the share and the recipient. Delete the groups and service principals in the account console if you made them only for this project.
