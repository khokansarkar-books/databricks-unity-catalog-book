#!/usr/bin/env bash
# Acme Retail | Step 2 (section 18.3): service principals and account groups
#
# Run with an account-level CLI profile, signed in as an account admin:
#   databricks auth login --host https://accounts.cloud.databricks.com --account-id <your-account-id>
#   PROFILE=<profile-name> ./scripts/01_identities.sh
#
# The two service principals are printed in the book. The groups are the
# roles from section 18.1; most companies sync them from their identity
# provider with SCIM instead (Chapter 5). Skip any that already exist.
set -euo pipefail
P=(--profile "${PROFILE:-DEFAULT}")

# As printed in section 18.3
databricks account service-principals create "${P[@]}" --display-name retail-pipeline-sp
databricks account service-principals create "${P[@]}" --display-name governance-deploy-sp

# Added in this repo: the groups the SQL scripts grant to
for g in platform-admins sales-data-owners customer-data-owners supply-data-owners \
         retail-analysts store-managers store-managers-south store-managers-north \
         customer-pii-readers; do
  databricks account groups create "${P[@]}" --display-name "$g"
done

echo "Done. Add the groups and both service principals to your workspace,"
echo "and put test users in retail-analysts, store-managers and store-managers-south."
