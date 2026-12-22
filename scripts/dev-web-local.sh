#!/usr/bin/env bash
# Run the web app (apps/web) against the LOCAL farclimate Supabase stack.
#
#   pnpm dev:local
#
# Every Supabase setting is taken from `supabase status` and exported before Nuxt starts.
# Neither Nuxt nor the repo-root .env loader overrides a variable that is already set, so
# .env (which points at production) is ignored for these. The NUXT_* forms also override
# runtime config at run time.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! docker ps --format '{{.Names}}' | grep -qx "supabase_db_farclimate"; then
  echo "The local farclimate stack is not running. Start it with: supabase start" >&2
  exit 1
fi

status="$(supabase status --workdir "$ROOT" -o env 2>/dev/null)"
get() { printf '%s\n' "$status" | grep -E "^$1=" | head -n 1 | cut -d= -f2- | tr -d '"'; }

API_URL="$(get API_URL)"
PUBLISHABLE_KEY="$(get PUBLISHABLE_KEY)"
[[ -n "$PUBLISHABLE_KEY" ]] || PUBLISHABLE_KEY="$(get ANON_KEY)"
SECRET_KEY="$(get SECRET_KEY)"
[[ -n "$SECRET_KEY" ]] || SECRET_KEY="$(get SERVICE_ROLE_KEY)"

if [[ -z "$API_URL" || -z "$PUBLISHABLE_KEY" || -z "$SECRET_KEY" ]]; then
  echo "Could not read the local API URL and keys from \`supabase status\`." >&2
  exit 1
fi

export SUPABASE_URL="$API_URL"
export SUPABASE_PUBLISHABLE_KEY="$PUBLISHABLE_KEY"
export SUPABASE_SERVICE_ROLE_KEY="$SECRET_KEY"
export NUXT_PUBLIC_SUPABASE_URL="$API_URL"
export NUXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY="$PUBLISHABLE_KEY"
export NUXT_SUPABASE_SERVICE_ROLE_KEY="$SECRET_KEY"
export DATABASE_URL="postgresql://postgres:postgres@127.0.0.1:55322/postgres"

echo "Web app -> local Supabase at $API_URL"
cd "$ROOT/apps/web"
exec pnpm dev "$@"
