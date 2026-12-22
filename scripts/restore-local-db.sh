#!/usr/bin/env bash
# Restore a backup made by `pnpm db:backup` into the LOCAL farclimate Supabase stack.
#
#   bash scripts/restore-local-db.sh backups/<stamp>
#   bash scripts/restore-local-db.sh            # newest folder under backups/
#
# The target is hard-wired to the local stack defined in supabase/config.toml
# (project_id "farclimate", db on 127.0.0.1:55322). It never reads DATABASE_URL,
# so it cannot touch the hosted project. Start the stack first: `supabase start`.
#
# The local database is wiped (`supabase db reset`) and rebuilt from roles.sql,
# schema.sql and data.sql.gz. The backup excludes the auth and storage schemas,
# so there are no users locally: rows in human.* keep their owner ids but no
# matching auth.users row (session_replication_role = replica lets them load).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCAL_DB_URL="postgresql://postgres:postgres@127.0.0.1:55322/postgres"
CONTAINER="supabase_db_farclimate"

BACKUP_DIR="${1:-}"
if [[ -z "$BACKUP_DIR" ]]; then
  BACKUP_DIR="$(ls -d "$ROOT"/backups/*/ 2>/dev/null | sort | tail -n 1)"
  [[ -n "$BACKUP_DIR" ]] || { echo "No backups found under backups/. Run \`pnpm db:backup\` first." >&2; exit 1; }
fi
BACKUP_DIR="$(cd "$BACKUP_DIR" && pwd)"

for f in roles.sql schema.sql data.sql.gz; do
  [[ -f "$BACKUP_DIR/$f" ]] || { echo "Missing $BACKUP_DIR/$f" >&2; exit 1; }
done

if ! docker ps --format '{{.Names}}' | grep -qx "$CONTAINER"; then
  echo "Container $CONTAINER is not running. Start the local stack: supabase start (from $ROOT)." >&2
  exit 1
fi

echo "Restoring $BACKUP_DIR"
echo "into     $LOCAL_DB_URL (container $CONTAINER)"

# --workdir pins the reset to this repo's stack, whatever the current directory.
supabase db reset --local --workdir "$ROOT"

# data.sql.gz does contain auth.* and storage.* rows (users, sessions, tokens):
# `supabase db dump --data-only` includes them despite what manifest.txt says.
# They are skipped here: the local stack keeps its own auth/storage schemas, whose
# GoTrue version may not match the hosted one, and no production credentials are
# copied into the local database.
skip_managed_schemas() {
  awk '
    /^COPY "(auth|storage)"\./ { skipping = 1; next }
    skipping && /^\\\.$/        { skipping = 0; next }
    skipping                    { next }
    /setval\(.\"(auth|storage)\"\./ { next }
    { print }
  '
}

{
  cat "$BACKUP_DIR/roles.sql"
  # The dump sets client_min_messages = warning, which lets through dozens of harmless
  # "no privileges were granted" warnings for extension-owned functions. Errors still stop.
  sed 's/^SET client_min_messages = warning;$/SET client_min_messages = error;/' "$BACKUP_DIR/schema.sql"
  echo "SET session_replication_role = replica;"
  gunzip -c "$BACKUP_DIR/data.sql.gz" | skip_managed_schemas \
    | sed 's/^SET client_min_messages = warning;$/SET client_min_messages = error;/'
} | psql "$LOCAL_DB_URL" -X -q --single-transaction -v ON_ERROR_STOP=1 >/dev/null

# PostgREST reads pgrst.db_schemas (set by roles.sql) on reload.
psql "$LOCAL_DB_URL" -X -q -c "NOTIFY pgrst, 'reload config'; NOTIFY pgrst, 'reload schema';"

echo "Restore complete. Row counts:"
psql "$LOCAL_DB_URL" -X -q -A -F ' ' -t -c "
  select 'projects_cordis', count(*) from public.projects_cordis
  union all select 'entities_cordis', count(*) from public.entities_cordis
  union all select 'project_entities', count(*) from public.project_entities
  union all select 'products', count(*) from public.products"
