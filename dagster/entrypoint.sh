#!/bin/bash
set -e

mkdir -p /shared/db

echo "Running dbt setup..."

cd /postcard_company
if [ ! -d dbt_packages ] || [ -z "$(ls -A dbt_packages)" ] || [ packages.yml -nt dbt_packages ]; then
  dbt deps
  touch dbt_packages
fi
dbt parse

echo "Starting Dagster..."

# Forward CMD arguments to Dagster
exec dagster dev "$@"
