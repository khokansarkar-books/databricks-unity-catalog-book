-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.1 Row-Level Security | Mapping Tables for Scalable Filters

CREATE FUNCTION acme_prod.security.region_filter_v2(region STRING)
RETURN EXISTS (
  SELECT 1 FROM acme_prod.security.region_access m
  WHERE m.region = region
    AND is_account_group_member(m.group_name)
);
