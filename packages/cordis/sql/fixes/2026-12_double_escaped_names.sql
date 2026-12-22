-- One-off data fix (Dec 2026): two CORDIS organisation names were stored CSV-escaped,
-- because CORDIS sends them that way inside the XML:
--
--   999978239  legal_name  "NATIONAL CENTER FOR SCIENTIFIC RESEARCH ""DEMOKRITOS"""
--              short_name  "NCSR ""D"""
--   937861670  legal_name  "RIGA MUNICIPAL AGENCY ""RIGA ENERGY AGENCY"""
--
-- parse-xml.ts (organisationName) now unescapes them on parse, but a `cordis:push` to
-- apply that would also overwrite every value edited through /admin. This touches only
-- these rows, and only while they still hold the escaped form, so it is idempotent and
-- leaves alone anything already corrected by hand.
--
-- Run with: psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f packages/cordis/sql/fixes/2026-12_double_escaped_names.sql

begin;

update public.entities_cordis
set legal_name = replace(regexp_replace(legal_name, '^"(.*)"$', '\1'), '""', '"')
where cordis_id in ('999978239', '937861670')
  and legal_name like '%""%';

update public.entities_cordis
set short_name = replace(regexp_replace(short_name, '^"(.*)"$', '\1'), '""', '"')
where cordis_id in ('999978239', '937861670')
  and short_name like '%""%';

select cordis_id, legal_name, short_name
from public.entities_cordis
where cordis_id in ('999978239', '937861670')
order by cordis_id;

commit;
