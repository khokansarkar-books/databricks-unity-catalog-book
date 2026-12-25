#!/usr/bin/env bash
# Mastering Databricks Unity Catalog | Chapter 14: Migrating from Hive Metastore to Unity Catalog | 14.1 Migration Readiness Assessment | Automating the Assessment

databricks labs install ucx
databricks labs ucx ensure-assessment-run
databricks labs ucx open-remote-config   # review settings
