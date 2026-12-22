-- RLS for the EU Mission layer tables (03_mission_tables.sql).
-- Public read; nobody writes through the API. `pnpm mission:push` loads them over
-- DATABASE_URL, which bypasses RLS.
--
-- Unlike 02_rls.sql, this file IS safe to run against the hosted project: these tables
-- were never secured by hand in the console, so there are no other policies to collide with.
-- Idempotent.
--
-- Supabase's default privileges grant ALL on new public tables to anon and authenticated,
-- so write privileges are revoked explicitly rather than merely not granted. If the admin
-- panel ever edits these tables, add a "Connected admins can manage <table>" policy (as in
-- 02_rls.sql) together with the matching grants.

-- `drop policy if exists` on a first run would print one NOTICE per table.
set client_min_messages = warning;

grant usage on schema public to anon, authenticated;

revoke insert, update, delete, truncate, references, trigger on table
  public.mission_projects,
  public.mission_territories,
  public.mission_project_territories,
  public.mission_eea_signatories,
  public.mission_actors,
  public.mission_actor_entities,
  public.mission_actor_territories,
  public.mission_actor_signatories,
  public.data_sources
from anon, authenticated;

grant select on table
  public.mission_projects,
  public.mission_territories,
  public.mission_project_territories,
  public.mission_eea_signatories,
  public.mission_actors,
  public.mission_actor_entities,
  public.mission_actor_territories,
  public.mission_actor_signatories,
  public.data_sources
to anon, authenticated;

alter table public.mission_projects enable row level security;
alter table public.mission_territories enable row level security;
alter table public.mission_project_territories enable row level security;
alter table public.mission_eea_signatories enable row level security;
alter table public.mission_actors enable row level security;
alter table public.mission_actor_entities enable row level security;
alter table public.mission_actor_territories enable row level security;
alter table public.mission_actor_signatories enable row level security;
alter table public.data_sources enable row level security;

drop policy if exists "Public read access" on public.mission_projects;
create policy "Public read access" on public.mission_projects for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.mission_territories;
create policy "Public read access" on public.mission_territories for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.mission_project_territories;
create policy "Public read access" on public.mission_project_territories for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.mission_eea_signatories;
create policy "Public read access" on public.mission_eea_signatories for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.mission_actors;
create policy "Public read access" on public.mission_actors for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.mission_actor_entities;
create policy "Public read access" on public.mission_actor_entities for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.mission_actor_territories;
create policy "Public read access" on public.mission_actor_territories for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.mission_actor_signatories;
create policy "Public read access" on public.mission_actor_signatories for select to anon, authenticated using (true);
drop policy if exists "Public read access" on public.data_sources;
create policy "Public read access" on public.data_sources for select to anon, authenticated using (true);
