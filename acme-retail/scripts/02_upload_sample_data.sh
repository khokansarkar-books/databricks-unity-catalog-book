#!/usr/bin/env bash
# Acme Retail | Upload the sample order files to the landing volume
#
# Run after sql/02_catalogs.sql has created sales_prod.bronze.landing:
#   PROFILE=<workspace-profile> ./scripts/02_upload_sample_data.sh
set -euo pipefail
cd "$(dirname "$0")/.."
databricks fs cp --profile "${PROFILE:-DEFAULT}" --recursive --overwrite \
  data/orders dbfs:/Volumes/sales_prod/bronze/landing/orders
databricks fs ls --profile "${PROFILE:-DEFAULT}" dbfs:/Volumes/sales_prod/bronze/landing/orders
