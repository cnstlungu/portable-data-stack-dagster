#!/bin/bash
set -e

echo "Running dbt setup..."

cd /postcard_company
if [ ! -d dbt_packages ] || [ -z "$(ls -A dbt_packages)" ]; then
  dbt deps
fi
dbt parse

echo "Starting Dagster..."

# Forward CMD arguments to Dagster
exec dagster dev "$@"