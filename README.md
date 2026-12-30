<p align="center">
  <a href="https://www.amazon.com/dp/B0HQQ1GY8Z"><img src="docs/images/cover.jpg" alt="Mastering Databricks Unity Catalog, January 2027 edition, by Khokan Sarkar" width="260"></a>
</p>

<h1 align="center">Mastering Databricks Unity Catalog</h1>

<p align="center"><b>A Practical Guide to Data Governance, Security, Access Control, Lineage, and Enterprise Architecture</b><br>
Companion code for the book by <b>Khokan Sarkar</b> · January 2027 edition<br>
<i>The Databricks Data and AI Engineering Series</i></p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0HQQ1GY8Z"><b>Kindle edition on Amazon</b></a> &nbsp;·&nbsp;
  <a href="https://www.amazon.com/dp/B0HQPY7RC1"><b>Paperback on Amazon</b></a>
</p>

---

## About the book

*Mastering Databricks Unity Catalog* is a practical guide to governing data and AI on Databricks. It covers the metastore and the three-level namespace, storage credentials and external locations, managed and external tables and volumes, identities and privileges, row filters, column masks and **attribute-based access control (ABAC)** with governed tags, discovery and lineage, audit with system tables, **OpenSharing** (formerly Delta Sharing), Lakehouse Federation, governed AI assets and **Unity Gateway**, automation with the CLI, Python SDK and Terraform, migration from the Hive metastore, and enterprise architecture patterns.

The last chapter brings it together in one project: a governed platform for Acme Retail, a fictional retailer with 300 stores. This repository holds that project, ready to run, plus every code listing from the book, named by section.

<p align="center">
  <img src="docs/images/uc-architecture-layers.png" alt="Unity Catalog architecture layers: users and workloads, compute, Unity Catalog as the control plane, cloud storage and the account layer" width="820">
  <br><sub>Figure 2.1 from the book: Unity Catalog architecture layers</sub>
</p>

### What you will build

- Domain catalogs for sales, customer, supply and shared data, with medallion schemas and a landing volume
- Storage credentials and external locations, service principals and role-based grants
- A row filter that shows store managers only their own region
- An ABAC policy that masks every column tagged as personal data, including columns added later
- A governed medallion pipeline with expectations, running as a service principal
- Lineage and audit queries on system tables, with a retained copy of audit events
- An OpenSharing share for an external supplier that does not use Databricks
- The same platform as code with a reusable Terraform module, and access tests for every requirement

<p align="center">
  <img src="docs/images/abac-policy-types.png" alt="Governed tags drive five kinds of ABAC policy: row filter, column mask, GRANT, DENY and service policy" width="820">
  <br><sub>Figure 6.3: governed tags drive five kinds of ABAC policy</sub>
</p>

<p align="center">
  <img src="docs/images/acme-retail-platform.png" alt="The complete governed platform for Acme Retail, from identity to operations" width="640">
  <br><sub>Figure 18.5: the complete governed platform for Acme Retail</sub>
</p>

The book explains every step and the design choices behind it, with 63 diagrams, review questions in every chapter and real-world architecture decisions for banking, healthcare and retail. **[Get the Kindle edition](https://www.amazon.com/dp/B0HQQ1GY8Z)** or **[the paperback](https://www.amazon.com/dp/B0HQPY7RC1)**.

## What is here

| Folder | Use it when you want to |
| --- | --- |
| [`acme-retail/`](acme-retail) | Build the Chapter 18 platform: SQL scripts in order, sample data, the pipeline, Terraform and access tests |
| [`chapters/`](chapters) | Copy a listing while you read. Files are named by book section |
| [`ERRATA.md`](ERRATA.md) | See corrections, and where the project differs from the printed code |

## Before you start

- A Databricks workspace with Unity Catalog, serverless compute and a SQL warehouse
- Metastore admin rights, or a sandbox metastore where you can create catalogs, storage credentials, shares and recipients
- Account admin rights to create groups and service principals (or ask your admin to create them)
- The [Databricks CLI](https://docs.databricks.com/dev-tools/cli/), signed in to your account and your workspace
- For the ABAC step: governed tags and ABAC enabled for your account
- On AWS, an S3 bucket and IAM role for managed storage. Azure and Google Cloud users can adapt `sql/01_storage.sql` from Chapter 3, or skip it if the metastore has default storage

> This project creates catalogs, a share and a recipient, and runs serverless compute, which is billable. Use a sandbox metastore, not production.

## Run it

The steps follow Chapter 18. Full details are in [`acme-retail/README.md`](acme-retail/README.md).

1. **Identities.** `PROFILE=<account-profile> ./acme-retail/scripts/01_identities.sh`
2. **Storage and catalogs.** In a SQL editor, run `sql/01_storage.sql` (edit the role and bucket first) and `sql/02_catalogs.sql`.
3. **Access control.** Run `sql/03_grants.sql`, `sql/04_row_filter.sql` and `sql/05_customer_pii.sql`.
4. **Sample data.** `PROFILE=<workspace-profile> ./acme-retail/scripts/02_upload_sample_data.sh`
5. **Pipeline.** Set your host in `acme-retail/databricks.yml`, then:

   ```bash
   cd acme-retail
   databricks bundle deploy -t dev
   databricks bundle run -t dev acme_retail_orders
   ```

6. **Lineage, audit and sharing.** Run `sql/06_lineage_audit.sql` and `sql/07_opensharing.sql`.
7. **Check.** Run `sql/08_validation.sql`.

| Table | Expected rows |
| --- | --- |
| `sales_prod.bronze.orders_raw` | 600 |
| `sales_prod.silver.orders` | 594 (6 rows dropped by expectations) |
| `sales_prod.gold.daily_sales` | 174 |
| `sales_prod.products.regional_sales` | 12 (3 for a South store manager) |
| `supplier_weekly_sales` for `SUP-2207` | 3 |

## Clean up

```bash
cd acme-retail && databricks bundle destroy -t dev
```

Then run [`acme-retail/sql/99_cleanup.sql`](acme-retail/sql/99_cleanup.sql). It permanently drops the four catalogs, the share and the recipient.

## Questions and corrections

Unity Catalog changes quickly. If something does not work, open an issue with the section number, the error message and your cloud (AWS, Azure or Google Cloud).

## Enjoying the book?

If this book or its code helped you, please consider leaving a short, honest review on Amazon. Reviews help other engineers find the book and help keep the series up to date.

**[Write a review on Amazon](https://www.amazon.com/review/create-review?asin=B0HQQ1GY8Z)** · ⭐ Star this repository on GitHub

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-unity-catalog/#posts): short, practical fixes for real problems

## Also in The Databricks Data and AI Engineering Series

- *Databricks for Data Engineers*
- *Mastering Databricks Lakeflow*
- *Mastering Databricks Lakebase*
- *Building AI Agents on Databricks*
- *Building Production Agentic Solutions on Databricks*
- *The Data Architect's Guide to Databricks*
- *Databricks AI/BI and Advanced Analytics*
- *Databricks Genie & Ontology*

[See all books by Khokan Sarkar on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks)

## Licence

The code is under the [MIT Licence](LICENSE). The licence covers the code only: the text, diagrams and cover of the book, including the images in [`docs/images`](docs/images), are © Khokan Sarkar, all rights reserved.

Databricks, Unity Catalog and Delta Sharing are trademarks of Databricks, Inc. This is an independent project, not affiliated with or endorsed by Databricks.
