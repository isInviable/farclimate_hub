## 1. SQL wrapper fix

- [x] 1.1 In `packages/db/sql/06_public_api.sql`, extend the `DROP FUNCTION IF EXISTS public.hybrid_search(...)` line to drop both the existing 8-arg signature `(text, text, int, text, text, float, float, int)` and the new 9-arg signature `(text, text, int, text, text, float, float, int, float)`
- [x] 1.2 Add `match_threshold float DEFAULT 0.0` as the last parameter of `public.hybrid_search` and forward it to `knowledge.hybrid_search` in the inner `SELECT * FROM ...` call
- [x] 1.3 Verify (`Read`) the file compiles mentally end-to-end: parameter list, body, and DROP statement all reference the new arity

## 2. Apply migration

- [x] 2.1 Run the project's standard DB push to re-apply `06_public_api.sql` against the active Supabase project (e.g. `pnpm --filter @farclimate/db push` or the equivalent script defined in `packages/db/package.json`)
- [x] 2.2 Confirm the push exits 0; if PostgREST schema cache appears stale, issue `NOTIFY pgrst, 'reload schema';` via the Supabase SQL editor

## 3. Verify in dev

- [x] 3.1 With the Nuxt dev server running, POST `{ "query": "fishery", "lang": "en", "limit": 60 }` to `/api/search` and confirm the dev server log no longer prints `[search] hybrid_search RPC failed, falling back to keyword`
- [x] 3.2 POST `{ "query": "fishery", "lang": "en", "limit": 5, "debug": true }` and confirm the response `debug.mode === 'hybrid'` and at least one hit has both `keyword_rank` and `semantic_rank` populated
- [x] 3.3 Smoke-test one Spanish query (e.g. `{ "query": "pesca", "lang": "es", "limit": 5, "debug": true }`) to confirm language pass-through still works

**Verified on 2026-12-22:** the SQL has been in `06_public_api.sql` since commit 81337b3. Both deployed `hybrid_search` functions accept `match_threshold`. `/api/search` returned `mode: hybrid` for `fishery` (en) and `pesca` (es), which it only does when the RPC succeeds; the server log itself was not read. The command that applies the SQL is `pnpm db:create`, not the `push` command named in task 2.1.
