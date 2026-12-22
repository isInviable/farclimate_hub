#!/usr/bin/env bash
# Run a command against the LOCAL farclimate Supabase stack instead of the hosted one.
#
#   bash scripts/with-local-db.sh pnpm mission:push --dry-run
#
# DATABASE_URL is exported before the command starts. The pipeline packages load
# the repo-root .env with dotenv, which never overrides a variable that is already
# set, so the command sees the local URL even though .env points at production.
set -euo pipefail

export DATABASE_URL="postgresql://postgres:postgres@127.0.0.1:55322/postgres"

if ! docker ps --format '{{.Names}}' | grep -qx "supabase_db_farclimate"; then
  echo "The local farclimate stack is not running. Start it with: supabase start" >&2
  exit 1
fi

exec "$@"
