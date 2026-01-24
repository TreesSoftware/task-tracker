#!/bin/bash
set -e

# Create additional databases for Rails 8 Solid Cache/Queue/Cable
# This script runs on first postgres initialization only

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" <<-EOSQL
    CREATE DATABASE task_tracker_production_cache;
    CREATE DATABASE task_tracker_production_queue;
    CREATE DATABASE task_tracker_production_cable;
EOSQL
