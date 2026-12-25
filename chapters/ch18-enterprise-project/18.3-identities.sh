#!/usr/bin/env bash
# Mastering Databricks Unity Catalog | Chapter 18: Complete Hands-On Enterprise Unity Catalog Project | 18.3 Configure Storage and Identities | Step 1: Identities

databricks account service-principals create \
  --display-name retail-pipeline-sp
databricks account service-principals create \
  --display-name governance-deploy-sp
