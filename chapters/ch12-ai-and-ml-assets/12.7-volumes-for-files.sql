-- Mastering Databricks Unity Catalog | Chapter 12: Unity Catalog for AI, Machine Learning, and Modern Data Assets | 12.7 Unstructured Data Governance | Volumes for Files

CREATE VOLUME retail_prod.knowledge.policy_docs
  COMMENT 'Approved customer-facing policy documents.';

GRANT READ VOLUME ON VOLUME retail_prod.knowledge.policy_docs
  TO `knowledge-pipeline-sp`;

ALTER VOLUME retail_prod.knowledge.policy_docs
  SET TAGS ('classification' = 'internal');
