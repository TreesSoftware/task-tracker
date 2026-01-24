#!/usr/bin/env bash
# exit on error
set -o errexit

bundle install
bin/rails assets:precompile
bin/rails assets:clean

# NOTE: db:migrate moved to startCommand - database not available during build
