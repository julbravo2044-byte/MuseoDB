#!/bin/sh
set -eu
mkdir -p results
for f in 01_staging 02_cleaning 03_eda 04_schema 05_migration 06_advanced 07_integrity; do
 docker compose exec -T -w /project db psql -U museum -d museodb -v ON_ERROR_STOP=1 -f sql/$f.sql > results/$f.txt
done
