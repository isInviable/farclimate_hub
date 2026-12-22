# EU Mission on Adaptation layer: source data

Input for `pnpm mission:push` (`src/push-mission.ts`), which loads it into the `mission_*` tables and
`data_sources`.

## Provenance

Copied unchanged from `public/data/` of the Connected Action Lab, a standalone static prototype built
outside this repository (`github.com/freirejuan/connected-action-v2`, commit `559b346`,
17 Nov 2026). The Lab is finished and frozen; this folder is now the only copy we maintain.

These files are the Lab's final outputs, not raw inputs. The Lab's Python pipeline that produced them
(`scripts/build_data.py`, `scripts/entity_catalogue.py`) was deliberately not ported: no further
Mission updates are expected. If one arrives, the cleaning and review steps would have to be redone.

What the outputs already include:

- **Project types and topics**: Mission Barometer, 6th update, Appendix 4 (cut-off 30 Sep 2025).
  MIP4Adapt is a Mission service contract, not a CORDIS project. It appears in
  `project_territories.json` with `project_id = "MIP4Adapt"` and has no row in
  `mission_projects.json`.
- **Territories**: Appendix 5 (cut-off 31 Mar 2026), cleaned by inViable. A duplicate Arousa row
  is excluded, and two review passes (8 and 9 Oct 2026) corrected codes, levels and formats. Each
  row's `cleaning` value records what was done to it.
- **Charter signatories**: the EEA Adaptation Dashboard (7 Oct 2026). `eea_signatories.json` and
  `eea_signatories_ids.json` hold the same 309 rows in the same order. The second adds the `E…` ids
  that `actors.json` refers to.
- **Unified entity catalogue** (`actors.json`): Appendix 5 authorities, EEA signatories and CORDIS
  partners matched by country, territory and normalised name. The manual review merged 31 groups
  of same-authority entries, and the agent-assisted nature review is also applied. `nature`,
  `signatory_source` and `nature_source` are in Spanish here. The loader maps them to
  language-neutral codes (`local_authority`, `annex5`, `review`…; the table is in
  `src/push-mission.ts`) and fails on any value it does not know.
- **Not loaded, derived instead**: `mission_projects.lifecycle` (ongoing/ended) would go stale, so
  `mission_projects_v` computes it from the CORDIS dates. `territories.n_projects` and
  `actors.cordis_types` are computed by `mission_territories_v` and `mission_actors_v`. The loader
  checks that the views reproduce the values in these files.
- **`meta.json`**: per-source cut-off dates and refresh notes, loaded into `data_sources`. Its
  `counts` block describes the Lab's October snapshot and is not loaded.

The CORDIS fields in these files are a 7 Oct 2026 snapshot. Our database holds its own CORDIS load
(15 Sep 2026) plus whatever has been edited through `/admin`. So the loader joins on `cordis_id`
only and copies no CORDIS field.

## Expected counts

| file | rows |
| --- | --- |
| `mission_projects.json` | 65 (IA 41, RIA 19, CSA 3, Cascade 2) |
| `territories.json` | 617 |
| `project_territories.json` | 871, of which 162 are MIP4Adapt |
| `eea_signatories.json` | 309 |
| `actors.json` | 1,738 (333 signatories), linked to 1,196 CORDIS entities |
