-- Acme Retail | Steps 1 and 3 (sections 18.2 and 18.3): catalogs, schemas and the landing volume
--
-- The sales catalog is as printed in section 18.3. The customer, supply and
-- shared catalogs follow the layout in section 18.2; the book describes them
-- but prints only sales_prod, so they are added here. Only the production
-- catalogs are created: add *_dev catalogs the same way if you want them.

-- Sales (as printed)
CREATE CATALOG IF NOT EXISTS sales_prod
  MANAGED LOCATION 's3://acme-retail-uc-prod/sales'
  COMMENT 'Sales domain, production';
ALTER CATALOG sales_prod OWNER TO `sales-data-owners`;

CREATE SCHEMA IF NOT EXISTS sales_prod.bronze;
CREATE SCHEMA IF NOT EXISTS sales_prod.silver;
CREATE SCHEMA IF NOT EXISTS sales_prod.gold;
CREATE SCHEMA IF NOT EXISTS sales_prod.products;

CREATE VOLUME IF NOT EXISTS sales_prod.bronze.landing
  COMMENT 'Daily POS and web order files';

-- Customer (added)
CREATE CATALOG IF NOT EXISTS customer_prod
  MANAGED LOCATION 's3://acme-retail-uc-prod/customer'
  COMMENT 'Customer domain, production';
CREATE SCHEMA IF NOT EXISTS customer_prod.bronze;
CREATE SCHEMA IF NOT EXISTS customer_prod.silver;
CREATE SCHEMA IF NOT EXISTS customer_prod.gold;
CREATE SCHEMA IF NOT EXISTS customer_prod.products;
CREATE SCHEMA IF NOT EXISTS customer_prod.security
  COMMENT 'Row filter and mask functions, and the region mapping table';

-- Supply (added)
CREATE CATALOG IF NOT EXISTS supply_prod
  MANAGED LOCATION 's3://acme-retail-uc-prod/supply'
  COMMENT 'Supply domain, production';
CREATE SCHEMA IF NOT EXISTS supply_prod.bronze;
CREATE SCHEMA IF NOT EXISTS supply_prod.silver;
CREATE SCHEMA IF NOT EXISTS supply_prod.gold;
CREATE SCHEMA IF NOT EXISTS supply_prod.products;

-- Shared reference and governance data (added)
CREATE CATALOG IF NOT EXISTS shared_prod
  MANAGED LOCATION 's3://acme-retail-uc-prod/shared'
  COMMENT 'Shared reference data and governance tables, production';
CREATE SCHEMA IF NOT EXISTS shared_prod.reference;
CREATE SCHEMA IF NOT EXISTS shared_prod.governance;

-- Hand the catalogs to their owners last, so you keep the rights to finish
-- the setup. Run these after 05_customer_pii.sql if you are not in the
-- owning group yourself.
-- ALTER CATALOG customer_prod OWNER TO `customer-data-owners`;
-- ALTER CATALOG supply_prod   OWNER TO `supply-data-owners`;
-- ALTER CATALOG shared_prod   OWNER TO `platform-admins`;
