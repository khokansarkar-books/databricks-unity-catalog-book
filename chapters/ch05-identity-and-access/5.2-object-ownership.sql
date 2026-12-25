-- Mastering Databricks Unity Catalog | Chapter 5: Identity Management and Access Control | 5.2 Administrative Roles and Object Ownership | Object Ownership

ALTER CATALOG finance_prod OWNER TO `finance-data-owners`;
ALTER SCHEMA finance_prod.payments OWNER TO `payments-stewards`;
ALTER TABLE finance_prod.payments.transactions
  OWNER TO `sp-payments-pipeline`;
