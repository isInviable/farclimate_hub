# Getting started

How to run the Hub and the two data pipelines on this machine.

## Prerequisites

- **Node 22** (see `.nvmrc`) and **pnpm** (this is a pnpm workspace). Run `nvm use` in the repo root before `pnpm install` or `pnpm dev`. Node 20 will skip Nuxt native bindings and compile `better-sqlite3` against the wrong ABI.
- Python 3 for the Climate-ADAPT `pipeline/`
- A `.env` at the **repo root** (copy [`.env.example`](../.env.example))
- The `apps/web` env that `@nuxtjs/supabase` expects (`NUXT_PUBLIC_SUPABASE_URL`, `NUXT_PUBLIC_SUPABASE_KEY`, plus the keys already listed in `.env.example`)

`DATABASE_URL` must be the **direct** Postgres URI from the Supabase dashboard, not the pooled one. Every `pnpm db:*` and `pnpm cordis:push` / `cordis:create` command uses it and **bypasses RLS**.

Do not point `DATABASE_URL` at hosted production unless you intend to load or change catalogue data.

## Install

From the repo root:

```bash
nvm use
pnpm install
```

The web app is `apps/web`. From that package:

```bash
cd apps/web
pnpm dev
```

The Hub is then at `http://localhost:3000`. Explorer, Connected Action (`/connected`), and admin (`/admin`) all read the hosted Supabase project configured in the web env.

## Local database (test before touching production)

A local Supabase stack holds a copy of the hosted database, so schema changes and loaders can be
rehearsed before they run against production. It is defined in [`supabase/config.toml`](../supabase/config.toml):
project id `farclimate`, ports 5532x (API `http://127.0.0.1:55321`, Postgres `127.0.0.1:55322`,
Studio `http://127.0.0.1:55323`). It runs next to other local Supabase projects, which use the
default 5432x ports. Realtime, Storage, Analytics, Edge Functions and the mail catcher are off.

```bash
supabase start                     # from the repo root; `supabase status` prints the local keys
pnpm db:backup                     # read-only dump of the hosted database into backups/<stamp>/
pnpm db:restore-local              # wipe the local database and load the newest backup
pnpm mission:push:local --dry-run  # any *:local script runs against the local stack
supabase stop                      # keeps the local data; `stop --no-backup` discards it
```

- `db:restore-local` (`scripts/restore-local-db.sh [backups/<stamp>]`) only ever targets
  `127.0.0.1:55322`. It resets that database with `supabase db reset --workdir <repo root>`, so it
  cannot reset another project's stack.
- The restore skips the `auth` and `storage` rows that the dump contains, so the local stack has
  no users and no production credentials. `human.*` rows load without their owners. To test
  `/admin` locally, sign up a local user and grant it the role with `public.assign_connected_admin`.
- The local copy reproduces the hosted RLS policies, which come from `schema.sql`. Do not run
  `cordis:create --with-rls` against it: the same reasons apply as for production.
- `scripts/with-local-db.sh <command>` exports the local `DATABASE_URL` before the command runs.
  The packages load `.env` with dotenv, which never overrides a variable that is already set.
- `mission:create` and `mission:push` refuse a non-local `DATABASE_URL` unless given `--remote`.
- `cordis:push:local` writes its change logs to `packages/cordis/data/audit_output/` like a real
  push. Pass `--outDir` somewhere outside the repo, so a rehearsal is not mistaken for a production
  push. `mission:push` reads the date of the last `changes_*.md` there.

## What to run for each job

### I want to look at the Hub

`pnpm dev` in `apps/web` is enough. No pipeline command is required.

### A new batch of Climate-ADAPT case studies arrived

Follow the numbered list in the [root README](../README.md) (`pipeline/` then `pnpm db:push`). Detail: [`pipeline/README.md`](../pipeline/README.md) and [`packages/db/README.md`](../packages/db/README.md).

Always `pnpm db:backup` first. `pnpm db:reset` / `db:drop` wipe the `knowledge` schema; they do not touch CORDIS tables, but they are still destructive.

### A new Mission Projects Catalogue arrived

That is a CORDIS refresh, not a Climate-ADAPT load. Follow [cordis-pipeline.md](cordis-pipeline.md).

### I changed something in the Supabase console

For CORDIS tables, run `pnpm cordis:drift` and back-port every `LIVE_IS_BETTER` finding into `packages/cordis/sql/` or `taxonomy.ts`. For knowledge/auth/human, the SQL in `packages/db/sql/` and `packages/supabase-setup/sql/` is what the next bootstrap will apply.

## Tests (web)

From `apps/web`:

```bash
pnpm test
pnpm typecheck
```

Targeted suites exist for pinboard RLS, artifacts, and multilingual search (`package.json` in `apps/web`).
