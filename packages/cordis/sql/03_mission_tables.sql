-- EU Mission on Adaptation layer over the CORDIS catalogue (public schema).
-- Idempotent: CREATE TABLE IF NOT EXISTS only. Never DROP.
-- Safe to run against the hosted project: `pnpm mission:create` (with 04_mission_rls.sql).
--
-- Source: packages/cordis/data/mission/ (see its README), loaded by `pnpm mission:push`.
-- The data is static: it joins the live CORDIS tables on cordis_id at load time and
-- copies no CORDIS field, so edits made through /admin stay the only version.
--
-- Not part of 01_tables.sql, so `cordis:drift` does not check these tables.

-- One row per Mission project (Barometer Appendix 4). Projects added to CORDIS later
-- simply have no row here. Whether a project is ongoing is not stored: it would go stale,
-- so mission_projects_v derives it from the CORDIS dates. The n_* columns are Barometer
-- figures, not counts of rows in these tables.
create table if not exists public.mission_projects (
  project_id uuid primary key references public.projects_cordis (id) on delete cascade,
  mission_name text not null,
  project_type text not null check (project_type in ('RIA', 'IA', 'CSA', 'Cascade')),
  funding_scheme text,
  framework text,
  type_note text,
  call_year integer,
  master_call text,
  topic_code text,
  topic_title text,
  in_annex5 boolean not null default false,
  territory_note text,
  n_authorities integer,
  n_demonstrators integer,
  n_replicators integer,
  n_signatory_authorities integer,
  n_countries_territories integer,
  n_territory_codes integer
);

-- Territories named in Barometer Appendix 5 (cleaned). id is the dataset's own T0001… key.
-- The number of projects per territory is derived in mission_territories_v, not stored.
create table if not exists public.mission_territories (
  id text primary key,
  name text not null,
  catalogue_name text,
  country text,
  codes text[] not null default '{}',
  is_signatory boolean not null default false,
  roles text[] not null default '{}',
  lat double precision,
  lon double precision
);

-- Where each project acts. MIP4Adapt (the Mission's technical-assistance contract) is not a
-- CORDIS project, so its rows carry programme = 'MIP4Adapt' and no project_id.
create table if not exists public.mission_project_territories (
  id integer generated always as identity primary key,
  project_id uuid references public.projects_cordis (id) on delete cascade,
  programme text,
  territory_id text not null references public.mission_territories (id) on delete cascade,
  code text,
  code_system text,
  level integer,
  role text check (role in ('Demonstrator', 'Replicator')),
  is_signatory boolean not null default false,
  cleaning text,
  check ((project_id is null) <> (programme is null))
);

-- Mission Charter signatories (EEA Adaptation Dashboard). id is the dataset's E001… key.
create table if not exists public.mission_eea_signatories (
  id text primary key,
  name text not null,
  country text,
  level text,
  nuts text,
  nuts_original text,
  codes text[] not null default '{}'
);

-- Unified entity catalogue: one row per real-world organisation, whether it appears as an
-- Appendix 5 authority, an EEA signatory, a CORDIS partner, or several of these.
-- nature, signatory_source and nature_source hold language-neutral codes; the web app
-- translates them. seats is the CORDIS NUTS-3 of the organisation's seat, as reviewed in the
-- Lab (10 actors carry a corrected code where CORDIS only gives the country or another region).
create table if not exists public.mission_actors (
  id text primary key,
  name text not null,
  nature text not null check (nature in (
    'local_authority', 'regional_authority', 'national_authority', 'other_public_body',
    'university', 'research_centre', 'company', 'ngo', 'other'
  )),
  country text,
  home_nuts3 text,
  codes text[] not null default '{}',
  seats text[] not null default '{}',
  level integer,
  signatory boolean not null default false,
  signatory_source text check (signatory_source in ('eea', 'annex5')),
  nature_source text check (nature_source in ('cordis', 'annex5', 'eea', 'review', 'rules'))
);

-- Each CORDIS entity, Appendix 5 territory and EEA signatory belongs to exactly one actor,
-- hence the unique indexes on the target side.
create table if not exists public.mission_actor_entities (
  actor_id text not null references public.mission_actors (id) on delete cascade,
  entity_id uuid not null references public.entities_cordis (id) on delete cascade,
  primary key (actor_id, entity_id)
);

create table if not exists public.mission_actor_territories (
  actor_id text not null references public.mission_actors (id) on delete cascade,
  territory_id text not null references public.mission_territories (id) on delete cascade,
  primary key (actor_id, territory_id)
);

create table if not exists public.mission_actor_signatories (
  actor_id text not null references public.mission_actors (id) on delete cascade,
  signatory_id text not null references public.mission_eea_signatories (id) on delete cascade,
  primary key (actor_id, signatory_id)
);

-- Cut-off date and refresh cadence per data source, shown on the Connected dashboard.
-- cutoff_date is text because sources are dated to different precisions (2026-05, 2026-10-07).
-- `cordis:push` sets the 'cordis' row to the day of the push.
create table if not exists public.data_sources (
  key text primary key,
  label text not null,
  cutoff_date text,
  url text,
  refresh text
);

create index if not exists mission_project_territories_project_id_idx on public.mission_project_territories (project_id);
create index if not exists mission_project_territories_territory_id_idx on public.mission_project_territories (territory_id);
create unique index if not exists mission_actor_entities_entity_id_idx on public.mission_actor_entities (entity_id);
create unique index if not exists mission_actor_territories_territory_id_idx on public.mission_actor_territories (territory_id);
create unique index if not exists mission_actor_signatories_signatory_id_idx on public.mission_actor_signatories (signatory_id);
