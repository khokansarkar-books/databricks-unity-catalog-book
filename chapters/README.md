# Listings by chapter

Every code listing in the January 2027 edition of the book, as printed, one file per listing. **Fragment** means the listing shows part of a file or a pattern and does not run on its own. Names such as `sales_prod`, `retail-analysts` and the S3 paths are the book's examples: change them to your own.

For a project you can run from start to finish, use [`acme-retail/`](../acme-retail), the Chapter 18 project.

Chapter 1 has no listings.

## Chapter 2: Unity Catalog Architecture and Core Components

| Section | File | Type |
| --- | --- | --- |
| 2.3 | [`2.3-fully-qualified-and-relative-names.sql`](ch02-architecture/2.3-fully-qualified-and-relative-names.sql) | Complete |
| 2.3 | [`2.3-fully-qualified-and-relative-names-2.sql`](ch02-architecture/2.3-fully-qualified-and-relative-names-2.sql) | Complete |
| 2.4 | [`2.4-managed-tables.sql`](ch02-architecture/2.4-managed-tables.sql) | Complete |
| 2.4 | [`2.4-external-tables.sql`](ch02-architecture/2.4-external-tables.sql) | Complete |
| 2.4 | [`2.4-volumes.txt`](ch02-architecture/2.4-volumes.txt) | Fragment |
| 2.5 | [`2.5-comments-and-tags.sql`](ch02-architecture/2.5-comments-and-tags.sql) | Complete |
| 2.5 | [`2.5-querying-metadata-with-information-schema.sql`](ch02-architecture/2.5-querying-metadata-with-information-schema.sql) | Complete |
| 2.7 | [`2.7-unity-catalog-architecture-walkthrough.sql`](ch02-architecture/2.7-unity-catalog-architecture-walkthrough.sql) | Complete |

## Chapter 3: Setting Up Unity Catalog on AWS, Azure, and GCP

| Section | File | Type |
| --- | --- | --- |
| 3.1 | [`3.1-workspaces-and-automatic-enablement.sql`](ch03-setup/3.1-workspaces-and-automatic-enablement.sql) | Complete |
| 3.3 | [`3.3-delegating-privileges.sql`](ch03-setup/3.3-delegating-privileges.sql) | Complete |
| 3.4 | [`3.4-creating-a-catalog-with-managed-storage.sql`](ch03-setup/3.4-creating-a-catalog-with-managed-storage.sql) | Complete |
| 3.4 | [`3.4-creating-schemas.sql`](ch03-setup/3.4-creating-schemas.sql) | Complete |
| 3.4 | [`3.4-granting-initial-access.sql`](ch03-setup/3.4-granting-initial-access.sql) | Complete |
| 3.5 | [`3.5-create-an-external-location.sql`](ch03-setup/3.5-create-an-external-location.sql) | Complete |
| 3.6 | [`3.6-lab-steps.sql`](ch03-setup/3.6-lab-steps.sql) | Complete |
| 3.6 | [`3.6-verifying-the-setup.sql`](ch03-setup/3.6-verifying-the-setup.sql) | Complete |

## Chapter 4: Storage Management and Data Objects

| Section | File | Type |
| --- | --- | --- |
| 4.2 | [`4.2-read-only-locations.sql`](ch04-storage-and-objects/4.2-read-only-locations.sql) | Complete |
| 4.3 | [`4.3-managed-tables.sql`](ch04-storage-and-objects/4.3-managed-tables.sql) | Complete |
| 4.3 | [`4.3-external-tables.sql`](ch04-storage-and-objects/4.3-external-tables.sql) | Complete |
| 4.3 | [`4.3-catalog-commits-and-writes-from-other.sql`](ch04-storage-and-objects/4.3-catalog-commits-and-writes-from-other.sql) | Complete |
| 4.3 | [`4.3-recovering-dropped-catalogs-and-schemas.sql`](ch04-storage-and-objects/4.3-recovering-dropped-catalogs-and-schemas.sql) | Complete |
| 4.4 | [`4.4-volume-paths.txt`](ch04-storage-and-objects/4.4-volume-paths.txt) | Fragment |
| 4.4 | [`4.4-managed-volumes.sql`](ch04-storage-and-objects/4.4-managed-volumes.sql) | Complete |
| 4.4 | [`4.4-external-volumes.sql`](ch04-storage-and-objects/4.4-external-volumes.sql) | Complete |
| 4.5 | [`4.5-views.sql`](ch04-storage-and-objects/4.5-views.sql) | Complete |
| 4.5 | [`4.5-materialized-views.sql`](ch04-storage-and-objects/4.5-materialized-views.sql) | Complete |

## Chapter 5: Identity Management and Access Control

| Section | File | Type |
| --- | --- | --- |
| 5.2 | [`5.2-object-ownership.sql`](ch05-identity-and-access/5.2-object-ownership.sql) | Complete |
| 5.3 | [`5.3-privileges-that-do-not-grant-data.sql`](ch05-identity-and-access/5.3-privileges-that-do-not-grant-data.sql) | Complete |
| 5.4 | [`5.4-granting-and-revoking-privileges.sql`](ch05-identity-and-access/5.4-granting-and-revoking-privileges.sql) | Complete |
| 5.4 | [`5.4-how-inheritance-works.sql`](ch05-identity-and-access/5.4-how-inheritance-works.sql) | Complete |
| 5.4 | [`5.4-inspecting-effective-privileges.sql`](ch05-identity-and-access/5.4-inspecting-effective-privileges.sql) | Complete |
| 5.7 | [`5.7-transfer-ownership-to-a-group.sql`](ch05-identity-and-access/5.7-transfer-ownership-to-a-group.sql) | Complete |
| 5.7 | [`5.7-grant-read-access-to-analysts.sql`](ch05-identity-and-access/5.7-grant-read-access-to-analysts.sql) | Complete |
| 5.7 | [`5.7-allow-discovery-without-data-access.sql`](ch05-identity-and-access/5.7-allow-discovery-without-data-access.sql) | Complete |
| 5.7 | [`5.7-grant-write-access-to-the-pipeline.sql`](ch05-identity-and-access/5.7-grant-write-access-to-the-pipeline.sql) | Complete |
| 5.7 | [`5.7-delegate-grant-management-to-stewards.sql`](ch05-identity-and-access/5.7-delegate-grant-management-to-stewards.sql) | Complete |
| 5.7 | [`5.7-verify-access.sql`](ch05-identity-and-access/5.7-verify-access.sql) | Complete |
| 5.7 | [`5.7-revoke-and-re-test.sql`](ch05-identity-and-access/5.7-revoke-and-re-test.sql) | Complete |

## Chapter 6: Fine-Grained Security and Attribute-Based Access Control

| Section | File | Type |
| --- | --- | --- |
| 6.1 | [`6.1-creating-and-applying-a-row-filter.sql`](ch06-row-filters-masks-and-abac/6.1-creating-and-applying-a-row-filter.sql) | Complete |
| 6.1 | [`6.1-mapping-tables-for-scalable-filters.sql`](ch06-row-filters-masks-and-abac/6.1-mapping-tables-for-scalable-filters.sql) | Complete |
| 6.2 | [`6.2-creating-and-applying-a-column-mask.sql`](ch06-row-filters-masks-and-abac/6.2-creating-and-applying-a-column-mask.sql) | Complete |
| 6.3 | [`6.3-building-a-dynamic-view.sql`](ch06-row-filters-masks-and-abac/6.3-building-a-dynamic-view.sql) | Complete |
| 6.4 | [`6.4-an-example-policy.sql`](ch06-row-filters-masks-and-abac/6.4-an-example-policy.sql) | Complete |
| 6.4 | [`6.4-grant-policies.sql`](ch06-row-filters-masks-and-abac/6.4-grant-policies.sql) | Complete |
| 6.5 | [`6.5-applying-tags.sql`](ch06-row-filters-masks-and-abac/6.5-applying-tags.sql) | Complete |
| 6.7 | [`6.7-phase-1-classify-the-data.sql`](ch06-row-filters-masks-and-abac/6.7-phase-1-classify-the-data.sql) | Complete |
| 6.7 | [`6.7-phase-2-build-reusable-security-functions.sql`](ch06-row-filters-masks-and-abac/6.7-phase-2-build-reusable-security-functions.sql) | Complete |

## Chapter 7: Metadata Management, Data Discovery, and Lineage

| Section | File | Type |
| --- | --- | --- |
| 7.1 | [`7.1-documenting-assets-in-unity-catalog.sql`](ch07-metadata-discovery-lineage/7.1-documenting-assets-in-unity-catalog.sql) | Complete |
| 7.3 | [`7.3-discovery-without-data-access.sql`](ch07-metadata-discovery-lineage/7.3-discovery-without-data-access.sql) | Complete |
| 7.3 | [`7.3-metric-views.sql`](ch07-metadata-discovery-lineage/7.3-metric-views.sql) | Complete |
| 7.4 | [`7.4-an-example.sql`](ch07-metadata-discovery-lineage/7.4-an-example.sql) | Complete |
| 7.6 | [`7.6-example-queries.sql`](ch07-metadata-discovery-lineage/7.6-example-queries.sql) | Complete |
| 7.6 | [`7.6-example-queries-2.sql`](ch07-metadata-discovery-lineage/7.6-example-queries-2.sql) | Complete |
| 7.6 | [`7.6-the-lineage-rest-api.http`](ch07-metadata-discovery-lineage/7.6-the-lineage-rest-api.http) | Fragment |
| 7.7 | [`7.7-automating-impact-checks.sql`](ch07-metadata-discovery-lineage/7.7-automating-impact-checks.sql) | Complete |

## Chapter 8: Auditing, Compliance, and Data Quality

| Section | File | Type |
| --- | --- | --- |
| 8.1 | [`8.1-structure-of-an-audit-event.sql`](ch08-audit-compliance-quality/8.1-structure-of-an-audit-event.sql) | Complete |
| 8.2 | [`8.2-example-permission-changes-in-the-last.sql`](ch08-audit-compliance-quality/8.2-example-permission-changes-in-the-last.sql) | Complete |
| 8.3 | [`8.3-finding-unprotected-sensitive-columns.sql`](ch08-audit-compliance-quality/8.3-finding-unprotected-sensitive-columns.sql) | Complete |
| 8.4 | [`8.4-prevent-table-constraints.sql`](ch08-audit-compliance-quality/8.4-prevent-table-constraints.sql) | Complete |
| 8.4 | [`8.4-detect-pipeline-expectations.sql`](ch08-audit-compliance-quality/8.4-detect-pipeline-expectations.sql) | Complete |
| 8.5 | [`8.5-gdpr.sql`](ch08-audit-compliance-quality/8.5-gdpr.sql) | Complete |

## Chapter 9: Unity Catalog with Delta Lake and Data Pipelines

| Section | File | Type |
| --- | --- | --- |
| 9.1 | [`9.1-the-transaction-log-as-a-governance.sql`](ch09-delta-lake-and-pipelines/9.1-the-transaction-log-as-a-governance.sql) | Complete |
| 9.2 | [`9.2-mapping-layers-to-catalogs-and-schemas.sql`](ch09-delta-lake-and-pipelines/9.2-mapping-layers-to-catalogs-and-schemas.sql) | Complete |
| 9.3 | [`9.3-gold-publish-and-certify.sql`](ch09-delta-lake-and-pipelines/9.3-gold-publish-and-certify.sql) | Complete |
| 9.4 | [`9.4-privileges-a-pipeline-needs.sql`](ch09-delta-lake-and-pipelines/9.4-privileges-a-pipeline-needs.sql) | Complete |
| 9.5 | [`9.5-defining-a-pipeline.py`](ch09-delta-lake-and-pipelines/9.5-defining-a-pipeline.py) | Complete |
| 9.6 | [`9.6-governing-pipeline-outputs.sql`](ch09-delta-lake-and-pipelines/9.6-governing-pipeline-outputs.sql) | Complete |
| 9.7 | [`9.7-prepare-the-landing-volume.sql`](ch09-delta-lake-and-pipelines/9.7-prepare-the-landing-volume.sql) | Complete |
| 9.7 | [`9.7-ingest-into-bronze.sql`](ch09-delta-lake-and-pipelines/9.7-ingest-into-bronze.sql) | Complete |
| 9.7 | [`9.7-clean-and-validate-in-silver.sql`](ch09-delta-lake-and-pipelines/9.7-clean-and-validate-in-silver.sql) | Complete |
| 9.7 | [`9.7-publish-a-gold-materialized-view.sql`](ch09-delta-lake-and-pipelines/9.7-publish-a-gold-materialized-view.sql) | Complete |
| 9.7 | [`9.7-grant-access-and-certify.sql`](ch09-delta-lake-and-pipelines/9.7-grant-access-and-certify.sql) | Complete |
| 9.7 | [`9.7-verify-quality-lineage-and-audit.sql`](ch09-delta-lake-and-pipelines/9.7-verify-quality-lineage-and-audit.sql) | Complete |

## Chapter 10: OpenSharing and Secure Data Collaboration

| Section | File | Type |
| --- | --- | --- |
| 10.2 | [`10.2-privileges-for-sharing.sql`](ch10-opensharing/10.2-privileges-for-sharing.sql) | Complete |
| 10.3 | [`10.3-databricks-to-databricks-sharing.sql`](ch10-opensharing/10.3-databricks-to-databricks-sharing.sql) | Complete |
| 10.6 | [`10.6-minimize-what-you-share.sql`](ch10-opensharing/10.6-minimize-what-you-share.sql) | Complete |
| 10.7 | [`10.7-prepare-the-data-to-share.sql`](ch10-opensharing/10.7-prepare-the-data-to-share.sql) | Complete |
| 10.7 | [`10.7-create-the-share.sql`](ch10-opensharing/10.7-create-the-share.sql) | Complete |
| 10.7 | [`10.7-create-the-recipients.sql`](ch10-opensharing/10.7-create-the-recipients.sql) | Complete |
| 10.7 | [`10.7-grant-the-share.sql`](ch10-opensharing/10.7-grant-the-share.sql) | Complete |
| 10.7 | [`10.7-consume-the-share.sql`](ch10-opensharing/10.7-consume-the-share.sql) | Complete |

## Chapter 11: Lakehouse Federation and External Data Sources

| Section | File | Type |
| --- | --- | --- |
| 11.2 | [`11.2-connections.sql`](ch11-lakehouse-federation/11.2-connections.sql) | Complete |
| 11.2 | [`11.2-foreign-catalogs.sql`](ch11-lakehouse-federation/11.2-foreign-catalogs.sql) | Complete |
| 11.2 | [`11.2-credentials-as-unity-catalog-secrets.py`](ch11-lakehouse-federation/11.2-credentials-as-unity-catalog-secrets.py) | Fragment |
| 11.3 | [`11.3-federated-queries.sql`](ch11-lakehouse-federation/11.3-federated-queries.sql) | Complete |
| 11.3 | [`11.3-checking-pushdown.sql`](ch11-lakehouse-federation/11.3-checking-pushdown.sql) | Complete |
| 11.5 | [`11.5-federation-vs-ingestion.sql`](ch11-lakehouse-federation/11.5-federation-vs-ingestion.sql) | Complete |

## Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets

| Section | File | Type |
| --- | --- | --- |
| 12.2 | [`12.2-registering-a-model.py`](ch12-ai-and-ml-assets/12.2-registering-a-model.py) | Complete |
| 12.2 | [`12.2-promoting-with-aliases.py`](ch12-ai-and-ml-assets/12.2-promoting-with-aliases.py) | Complete |
| 12.2 | [`12.2-model-privileges.sql`](ch12-ai-and-ml-assets/12.2-model-privileges.sql) | Complete |
| 12.3 | [`12.3-feature-tables-in-unity-catalog.py`](ch12-ai-and-ml-assets/12.3-feature-tables-in-unity-catalog.py) | Complete |
| 12.4 | [`12.4-unity-catalog-functions.sql`](ch12-ai-and-ml-assets/12.4-unity-catalog-functions.sql) | Complete |
| 12.4 | [`12.4-ai-functions-in-sql.sql`](ch12-ai-and-ml-assets/12.4-ai-functions-in-sql.sql) | Complete |
| 12.5 | [`12.5-controlling-who-can-use-what.sql`](ch12-ai-and-ml-assets/12.5-controlling-who-can-use-what.sql) | Complete |
| 12.7 | [`12.7-volumes-for-files.sql`](ch12-ai-and-ml-assets/12.7-volumes-for-files.sql) | Complete |
| 12.8 | [`12.8-operating-model.sql`](ch12-ai-and-ml-assets/12.8-operating-model.sql) | Complete |

## Chapter 13: Automation Using APIs, CLI, Python SDK, and Terraform

| Section | File | Type |
| --- | --- | --- |
| 13.1 | [`13.1-calling-the-api.sh`](ch13-automation/13.1-calling-the-api.sh) | Complete |
| 13.2 | [`13.2-configuring-authentication.sh`](ch13-automation/13.2-configuring-authentication.sh) | Complete |
| 13.2 | [`13.2-unity-catalog-commands.sh`](ch13-automation/13.2-unity-catalog-commands.sh) | Complete |
| 13.3 | [`13.3-getting-started.py`](ch13-automation/13.3-getting-started.py) | Complete |
| 13.3 | [`13.3-creating-objects-and-reading-metadata.py`](ch13-automation/13.3-creating-objects-and-reading-metadata.py) | Fragment |
| 13.3 | [`13.3-managing-grants.py`](ch13-automation/13.3-managing-grants.py) | Complete |
| 13.4 | [`13.4-provisioning-storage-access.tf`](ch13-automation/13.4-provisioning-storage-access.tf) | Complete |
| 13.5 | [`13.5-a-reusable-terraform-module.tf`](ch13-automation/13.5-a-reusable-terraform-module.tf) | Complete |
| 13.5 | [`13.5-a-reusable-terraform-module-2.tf`](ch13-automation/13.5-a-reusable-terraform-module-2.tf) | Fragment |
| 13.5 | [`13.5-importing-existing-objects.tf`](ch13-automation/13.5-importing-existing-objects.tf) | Fragment |
| 13.6 | [`13.6-authoritative-and-additive-grants.tf`](ch13-automation/13.6-authoritative-and-additive-grants.tf) | Complete |
| 13.7 | [`13.7-repository-layout.txt`](ch13-automation/13.7-repository-layout.txt) | Complete |
| 13.7 | [`13.7-the-pipeline.yml`](ch13-automation/13.7-the-pipeline.yml) | Fragment |

## Chapter 14: Migrating from Hive Metastore to Unity Catalog

| Section | File | Type |
| --- | --- | --- |
| 14.1 | [`14.1-automating-the-assessment.sh`](ch14-hive-metastore-migration/14.1-automating-the-assessment.sh) | Complete |
| 14.3 | [`14.3-upgrading-external-tables-with-sync.sql`](ch14-hive-metastore-migration/14.3-upgrading-external-tables-with-sync.sql) | Complete |
| 14.3 | [`14.3-copying-managed-tables.sql`](ch14-hive-metastore-migration/14.3-copying-managed-tables.sql) | Complete |
| 14.4 | [`14.4-privilege-mapping.sql`](ch14-hive-metastore-migration/14.4-privilege-mapping.sql) | Complete |
| 14.5 | [`14.5-updating-code.py`](ch14-hive-metastore-migration/14.5-updating-code.py) | Fragment |
| 14.6 | [`14.6-strategies.sql`](ch14-hive-metastore-migration/14.6-strategies.sql) | Complete |
| 14.7 | [`14.7-validating-data.sql`](ch14-hive-metastore-migration/14.7-validating-data.sql) | Complete |

## Chapter 15: Enterprise Unity Catalog Architecture and Design Patterns

| Section | File | Type |
| --- | --- | --- |
| 15.4 | [`15.4-dev-qa-and-prod-isolation.sql`](ch15-enterprise-architecture/15.4-dev-qa-and-prod-isolation.sql) | Complete |
| 15.6 | [`15.6-a-standard-domain-layout.txt`](ch15-enterprise-architecture/15.6-a-standard-domain-layout.txt) | Complete |
| 15.8 | [`15.8-recording-decisions.md`](ch15-enterprise-architecture/15.8-recording-decisions.md) | Complete |

## Chapter 16: Security Hardening, Monitoring, and Production Best Practices

| Section | File | Type |
| --- | --- | --- |
| 16.2 | [`16.2-hardening-storage.sql`](ch16-security-hardening/16.2-hardening-storage.sql) | Complete |
| 16.3 | [`16.3-controls-that-work.sql`](ch16-security-hardening/16.3-controls-that-work.sql) | Complete |
| 16.4 | [`16.4-detection.sql`](ch16-security-hardening/16.4-detection.sql) | Complete |
| 16.5 | [`16.5-alerts-and-runbooks.sql`](ch16-security-hardening/16.5-alerts-and-runbooks.sql) | Complete |
| 16.7 | [`16.7-useful-diagnostic-commands.sql`](ch16-security-hardening/16.7-useful-diagnostic-commands.sql) | Complete |

## Chapter 17: Real-World Enterprise Use Cases and Architecture Decisions

| Section | File | Type |
| --- | --- | --- |
| 17.1 | [`17.1-key-controls.sql`](ch17-real-world-use-cases/17.1-key-controls.sql) | Complete |
| 17.2 | [`17.2-key-controls.sql`](ch17-real-world-use-cases/17.2-key-controls.sql) | Complete |
| 17.3 | [`17.3-key-controls.sql`](ch17-real-world-use-cases/17.3-key-controls.sql) | Complete |

## Chapter 18: Complete Hands-On Enterprise Unity Catalog Project

| Section | File | Type |
| --- | --- | --- |
| 18.2 | [`18.2-design-catalog-and-schema-hierarchy.txt`](ch18-enterprise-project/18.2-design-catalog-and-schema-hierarchy.txt) | Complete |
| 18.3 | [`18.3-identities.sh`](ch18-enterprise-project/18.3-identities.sh) | Complete |
| 18.3 | [`18.3-storage.sql`](ch18-enterprise-project/18.3-storage.sql) | Complete |
| 18.3 | [`18.3-catalogs-and-landing-volumes.sql`](ch18-enterprise-project/18.3-catalogs-and-landing-volumes.sql) | Complete |
| 18.4 | [`18.4-role-based-grants.sql`](ch18-enterprise-project/18.4-role-based-grants.sql) | Complete |
| 18.4 | [`18.4-row-filter-for-store-managers.sql`](ch18-enterprise-project/18.4-row-filter-for-store-managers.sql) | Complete |
| 18.4 | [`18.4-abac-for-personal-data.sql`](ch18-enterprise-project/18.4-abac-for-personal-data.sql) | Complete |
| 18.5 | [`18.5-bronze-and-silver.sql`](ch18-enterprise-project/18.5-bronze-and-silver.sql) | Complete |
| 18.5 | [`18.5-gold-and-data-products.sql`](ch18-enterprise-project/18.5-gold-and-data-products.sql) | Complete |
| 18.6 | [`18.6-verify-lineage.sql`](ch18-enterprise-project/18.6-verify-lineage.sql) | Complete |
| 18.6 | [`18.6-retain-and-monitor-audit-data.sql`](ch18-enterprise-project/18.6-retain-and-monitor-audit-data.sql) | Complete |
| 18.7 | [`18.7-prepare-the-shared-data.sql`](ch18-enterprise-project/18.7-prepare-the-shared-data.sql) | Complete |
| 18.7 | [`18.7-create-the-share-and-recipient.sql`](ch18-enterprise-project/18.7-create-the-share-and-recipient.sql) | Complete |
| 18.8 | [`18.8-define-the-platform-in-terraform.tf`](ch18-enterprise-project/18.8-define-the-platform-in-terraform.tf) | Fragment |
| 18.9 | [`18.9-access-tests.sql`](ch18-enterprise-project/18.9-access-tests.sql) | Complete |
