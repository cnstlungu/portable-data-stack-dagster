#!/bin/bash
set -e

# Relax file creation mask so newly created DuckDB files in /shared/db are
# readable and writable by Superset (uid 1000) as well as Dagster.
umask 000
mkdir -p /shared/db
chmod -R a+rwX /shared/db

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
