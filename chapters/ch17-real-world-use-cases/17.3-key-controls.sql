-- Mastering Databricks Unity Catalog | Chapter 17: Real-World Enterprise Use Cases and Architecture Decisions | 17.3 Retail and Customer Analytics | Key Controls

CREATE OR REPLACE FUNCTION customer_prod.security.marketing_consent(cid STRING)
RETURN NOT is_account_group_member('marketing-analysts')
    OR EXISTS (SELECT 1 FROM customer_prod.consent.current c
               WHERE c.customer_id = cid AND c.marketing = true);

ALTER TABLE customer_prod.products.customer_360
  SET ROW FILTER customer_prod.security.marketing_consent ON (customer_id);
