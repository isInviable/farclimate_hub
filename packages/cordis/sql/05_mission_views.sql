-- Read views over the EU Mission layer, shaped like the Lab's JSON files (apps/web types/mission.ts)
-- so the web repository can read each one with a single select. They also derive the values
-- that would go stale if stored: whether a project is ongoing, and projects per territory.
--
-- Keys: every project and entity reference is the projects_cordis / entities_cordis uuid, the
-- same id the CORDIS tables and the web app's indexes use; the CORDIS identifiers come alongside.
--
-- security_invoker: the views run with the caller's rights, so the base tables' RLS applies.
-- Idempotent: views hold no data, so each is dropped and recreated (create or replace cannot
-- change a view's columns). Safe against the hosted project: `pnpm mission:create`.

set client_min_messages = warning;

drop view if exists public.mission_projects_v;
drop view if exists public.mission_territories_v;
drop view if exists public.mission_project_territories_v;
drop view if exists public.mission_actors_v;

-- MissionProject. lifecycle comes from the live CORDIS dates; project_id is the uuid in
-- projects_cordis, cordis_id the identifier the Lab's code joins on.
create view public.mission_projects_v
with (security_invoker = true) as
select
  m.project_id,
  p.cordis_id,
  m.mission_name,
  m.project_type,
  m.funding_scheme,
  m.framework,
  m.type_note,
  m.call_year,
  m.master_call,
  m.topic_code,
  m.topic_title,
  case
    when p.start_date ~ '^\d{4}-\d{2}-\d{2}' and p.start_date::date > current_date then 'not started'
    when p.end_date ~ '^\d{4}-\d{2}-\d{2}' and p.end_date::date < current_date then 'ended'
    when p.start_date ~ '^\d{4}-\d{2}-\d{2}' or p.end_date ~ '^\d{4}-\d{2}-\d{2}' then 'ongoing'
  end as lifecycle,
  m.in_annex5,
  m.territory_note,
  m.n_authorities,
  m.n_demonstrators,
  m.n_replicators,
  m.n_signatory_authorities,
  m.n_countries_territories,
  m.n_territory_codes
from public.mission_projects m
join public.projects_cordis p on p.id = m.project_id;

-- MissionTerritory, with n_projects counted from the links (MIP4Adapt counts as one).
create view public.mission_territories_v
with (security_invoker = true) as
select
  t.id,
  t.name,
  t.catalogue_name,
  t.country,
  t.codes,
  t.is_signatory,
  (
    select count(distinct coalesce(pt.project_id::text, pt.programme))::int
    from public.mission_project_territories pt
    where pt.territory_id = t.id
  ) as n_projects,
  t.roles,
  t.lat,
  t.lon
from public.mission_territories t;

-- ProjectTerritory. project_id is the projects_cordis uuid, or the programme name for
-- MIP4Adapt (not a CORDIS project); cordis_id is null for MIP4Adapt.
create view public.mission_project_territories_v
with (security_invoker = true) as
select
  coalesce(pt.project_id::text, pt.programme) as project_id,
  p.cordis_id,
  pt.territory_id,
  pt.code,
  pt.code_system,
  pt.level,
  pt.role,
  pt.is_signatory,
  pt.cleaning
from public.mission_project_territories pt
left join public.projects_cordis p on p.id = pt.project_id;

-- Actor, with its links rebuilt as arrays. cordis_ids are CORDIS identifiers (what the
-- Lab's code matches), entity_ids the entities_cordis uuids, cordis_types the entity types
-- as they are now in the live catalogue.
create view public.mission_actors_v
with (security_invoker = true) as
select
  a.id,
  a.name,
  a.nature,
  a.country,
  a.home_nuts3,
  a.codes,
  a.seats,
  a.level,
  a.signatory,
  a.signatory_source,
  a.nature_source,
  coalesce(
    (select array_agg(x.territory_id order by x.territory_id)
     from public.mission_actor_territories x where x.actor_id = a.id),
    '{}'
  ) as annex_ids,
  coalesce(
    (select array_agg(x.signatory_id order by x.signatory_id)
     from public.mission_actor_signatories x where x.actor_id = a.id),
    '{}'
  ) as eea_ids,
  coalesce(
    (select array_agg(e.cordis_id order by e.cordis_id)
     from public.mission_actor_entities x
     join public.entities_cordis e on e.id = x.entity_id
     where x.actor_id = a.id),
    '{}'
  ) as cordis_ids,
  coalesce(
    (select array_agg(x.entity_id order by e.cordis_id)
     from public.mission_actor_entities x
     join public.entities_cordis e on e.id = x.entity_id
     where x.actor_id = a.id),
    '{}'
  ) as entity_ids,
  coalesce(
    (select array_agg(distinct t.name order by t.name)
     from public.mission_actor_entities x
     join public.entities_cordis e on e.id = x.entity_id
     join public.aux_entity_types t on t.id = e.organization_activity_type_id
     where x.actor_id = a.id),
    '{}'
  ) as cordis_types
from public.mission_actors a;

revoke all on table
  public.mission_projects_v,
  public.mission_territories_v,
  public.mission_project_territories_v,
  public.mission_actors_v
from anon, authenticated;

grant select on table
  public.mission_projects_v,
  public.mission_territories_v,
  public.mission_project_territories_v,
  public.mission_actors_v
to anon, authenticated;
