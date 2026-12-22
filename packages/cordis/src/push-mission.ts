import { existsSync, readdirSync, readFileSync } from "node:fs";
import { resolve } from "node:path";
import { sql } from "./config.js";
import { DATA_DIR, DEFAULT_AUDIT_DIR, getArgValue, hasFlag } from "./paths.js";
import { markdownTable, nowStamp, writeTextReport } from "./report.js";
import { confirmWriteTarget } from "./target.js";

// Loads the EU Mission layer (data/mission/*.json, see its README) into the mission_*
// tables and data_sources. The dataset is static, so every run replaces it wholesale
// inside one transaction. CORDIS ids are resolved to the live projects_cordis /
// entities_cordis uuids; no CORDIS field is copied, so /admin edits are untouched.

type Tx = typeof sql;

const DEFAULT_MISSION_DIR = resolve(DATA_DIR, "mission");
const CHUNK_SIZE = 500;
/** Not a CORDIS project: the Mission's technical-assistance service contract. */
const NON_CORDIS_PROGRAMMES = new Set(["MIP4Adapt"]);

// The Lab wrote these vocabularies in Spanish. The database stores language-neutral codes
// (checked by 03_mission_tables.sql) and the web app translates them.
const NATURE_CODES: Record<string, string> = {
  "Autoridad local": "local_authority",
  "Autoridad regional": "regional_authority",
  "Autoridad nacional": "national_authority",
  "Otro organismo público": "other_public_body",
  Universidad: "university",
  "Centro de investigación": "research_centre",
  Empresa: "company",
  "ONG / fundación / asociación": "ngo",
  Otra: "other",
};
const SIGNATORY_SOURCE_CODES: Record<string, string> = { EEA: "eea", "anexo 5": "annex5" };
const NATURE_SOURCE_CODES: Record<string, string> = {
  CORDIS: "cordis",
  "anexo 5": "annex5",
  EEA: "eea",
  "revisión": "review",
  reglas: "rules",
};

function toCode(codes: Record<string, string>, value: string, what: string): string {
  const code = codes[value];
  if (!code) throw new Error(`Unknown value for ${what}: "${value}". Add it to the code table in push-mission.ts.`);
  return code;
}

function toCodeOrNull(codes: Record<string, string>, value: string | null, what: string): string | null {
  return value === null ? null : toCode(codes, value, what);
}

class DryRunRollback extends Error {
  constructor() {
    super("dry run");
  }
}

type MissionProject = {
  cordis_id: string;
  mission_name: string;
  project_type: string;
  funding_scheme: string | null;
  framework: string | null;
  type_note: string | null;
  call_year: number | null;
  master_call: string | null;
  topic_code: string | null;
  topic_title: string | null;
  /** Barometer value; not stored (mission_projects_v derives it), only compared. */
  lifecycle: string | null;
  in_annex5: boolean;
  territory_note: string | null;
  n_authorities: number | null;
  n_demonstrators: number | null;
  n_replicators: number | null;
  n_signatory_authorities: number | null;
  n_countries_territories: number | null;
  n_territory_codes: number | null;
};

type Territory = {
  id: string;
  name: string;
  catalogue_name: string | null;
  country: string | null;
  codes: string[];
  is_signatory: boolean;
  /** Not stored (mission_territories_v counts it); checked against the view. */
  n_projects: number | null;
  roles: string[];
  lat: number | null;
  lon: number | null;
};

type ProjectTerritory = {
  project_id: string;
  territory_id: string;
  code: string | null;
  code_system: string | null;
  level: number | null;
  role: string | null;
  is_signatory: boolean;
  cleaning: string | null;
};

type Signatory = { nuts: string | null; codes: string[]; nuts_original: string | null; name: string; country: string | null; level: string | null };
type SignatoryId = { id: string; name: string; codes: string[] };

type Actor = {
  id: string;
  name: string;
  nature: string;
  country: string | null;
  home_nuts3: string | null;
  codes: string[];
  seats: string[];
  level: number | null;
  signatory: boolean;
  signatory_source: string | null;
  nature_source: string | null;
  annex_ids: string[];
  eea_ids: string[];
  cordis_ids: string[];
};

type Meta = {
  sources: { key: string; label: string; date?: string | null; url?: string | null; refresh?: string | null }[];
};

function readJson<T>(dir: string, name: string): T {
  const path = resolve(dir, `${name}.json`);
  if (!existsSync(path)) {
    throw new Error(`${path} not found. The Mission source files live in packages/cordis/data/mission/.`);
  }
  return JSON.parse(readFileSync(path, "utf8")) as T;
}

async function inChunks<T>(rows: T[], run: (chunk: T[]) => Promise<unknown>): Promise<void> {
  for (let index = 0; index < rows.length; index += CHUNK_SIZE) {
    await run(rows.slice(index, index + CHUNK_SIZE));
  }
}

/**
 * Date (YYYY-MM-DD) of the last committed `cordis:push`, read from its change log
 * `changes_<YYYY-MM-DD_HHMMSS>.md` in the audit folder (dry runs end in `_dryrun.md`).
 */
function lastCordisPushDate(auditDir: string): string | null {
  if (!existsSync(auditDir)) return null;
  const stamps = readdirSync(auditDir)
    .map((name) => /^changes_(\d{4}-\d{2}-\d{2})_\d{6}\.md$/.exec(name)?.[1])
    .filter((date): date is string => Boolean(date))
    .sort();
  return stamps.at(-1) ?? null;
}

/** Resolves CORDIS ids to uuids, collecting every id that has no row. */
function resolver(byCordis: Map<string, string>, missing: Set<string>) {
  return (cordisId: string): string | null => {
    const id = byCordis.get(cordisId);
    if (!id) missing.add(cordisId);
    return id ?? null;
  };
}

async function main() {
  confirmWriteTarget("mission:push");
  const dataDir = getArgValue("--dataDir") ?? DEFAULT_MISSION_DIR;
  const outDir = getArgValue("--outDir") ?? DEFAULT_AUDIT_DIR;
  const dryRun = hasFlag("--dry-run");
  const stamp = nowStamp();

  const missionProjects = readJson<MissionProject[]>(dataDir, "mission_projects");
  const territories = readJson<Territory[]>(dataDir, "territories");
  const projectTerritories = readJson<ProjectTerritory[]>(dataDir, "project_territories");
  const signatories = readJson<Signatory[]>(dataDir, "eea_signatories");
  const signatoryIds = readJson<SignatoryId[]>(dataDir, "eea_signatories_ids");
  const actors = readJson<Actor[]>(dataDir, "actors");
  const meta = readJson<Meta>(dataDir, "meta");

  // eea_signatories.json has the fields, eea_signatories_ids.json the E… ids, row for row.
  if (signatories.length !== signatoryIds.length) {
    throw new Error(
      `eea_signatories.json has ${signatories.length} rows but eea_signatories_ids.json has ${signatoryIds.length}.`,
    );
  }
  signatories.forEach((s, i) => {
    const withId = signatoryIds[i];
    if (s.name !== withId.name || s.codes.join("|") !== withId.codes.join("|")) {
      throw new Error(`eea_signatories files disagree at row ${i}: "${s.name}" vs "${withId.name}".`);
    }
  });

  console.log(
    `Loading ${missionProjects.length} Mission projects, ${territories.length} territories, ` +
      `${projectTerritories.length} project-territory links, ${signatories.length} signatories, ` +
      `${actors.length} actors from ${dataDir}${dryRun ? " (DRY RUN, will roll back)" : ""}`,
  );

  const expected = {
    mission_projects: missionProjects.length,
    mission_territories: territories.length,
    mission_project_territories: projectTerritories.length,
    mission_eea_signatories: signatories.length,
    mission_actors: actors.length,
    mission_actor_entities: actors.reduce((n, a) => n + a.cordis_ids.length, 0),
    mission_actor_territories: actors.reduce((n, a) => n + a.annex_ids.length, 0),
    mission_actor_signatories: actors.reduce((n, a) => n + a.eea_ids.length, 0),
    data_sources: meta.sources.length,
  };
  let counts: { table: string; n: number }[] = [];
  let lifecycleChanges: { cordis_id: string; name: string; source: string | null; now: string | null }[] = [];

  try {
    await sql.begin(async (rawTx) => {
      const tx = rawTx as unknown as Tx;

      // ---- CORDIS id → uuid ------------------------------------------------
      const projectRows = await tx<{ id: string; cordis_id: string }[]>`
        SELECT id, cordis_id FROM public.projects_cordis
      `;
      const entityRows = await tx<{ id: string; cordis_id: string }[]>`
        SELECT id, cordis_id FROM public.entities_cordis
      `;
      const missingProjects = new Set<string>();
      const missingEntities = new Set<string>();
      const projectUuid = resolver(new Map(projectRows.map((r) => [r.cordis_id, r.id])), missingProjects);
      const entityUuid = resolver(new Map(entityRows.map((r) => [r.cordis_id, r.id])), missingEntities);

      const missionRows = missionProjects.map((m) => ({
        project_id: projectUuid(m.cordis_id),
        mission_name: m.mission_name,
        project_type: m.project_type,
        funding_scheme: m.funding_scheme,
        framework: m.framework,
        type_note: m.type_note,
        call_year: m.call_year,
        master_call: m.master_call,
        topic_code: m.topic_code,
        topic_title: m.topic_title,
        in_annex5: m.in_annex5,
        territory_note: m.territory_note,
        n_authorities: m.n_authorities,
        n_demonstrators: m.n_demonstrators,
        n_replicators: m.n_replicators,
        n_signatory_authorities: m.n_signatory_authorities,
        n_countries_territories: m.n_countries_territories,
        n_territory_codes: m.n_territory_codes,
      }));

      const linkRows = projectTerritories.map((pt) => {
        const programme = NON_CORDIS_PROGRAMMES.has(pt.project_id) ? pt.project_id : null;
        return {
          project_id: programme ? null : projectUuid(pt.project_id),
          programme,
          territory_id: pt.territory_id,
          code: pt.code,
          code_system: pt.code_system,
          level: pt.level,
          role: pt.role,
          is_signatory: pt.is_signatory,
          cleaning: pt.cleaning,
        };
      });

      const actorEntityRows = actors.flatMap((a) =>
        a.cordis_ids.map((c) => ({ actor_id: a.id, entity_id: entityUuid(c) })),
      );

      if (missingProjects.size > 0 || missingEntities.size > 0) {
        throw new Error(
          [
            "Mission data refers to CORDIS records that are not in this database.",
            missingProjects.size
              ? `  projects_cordis lacks ${missingProjects.size}: ${[...missingProjects].join(", ")}`
              : "",
            missingEntities.size
              ? `  entities_cordis lacks ${missingEntities.size}: ${[...missingEntities].slice(0, 20).join(", ")}` +
                (missingEntities.size > 20 ? ", …" : "")
              : "",
            "Load CORDIS first, or check whether these were deleted on purpose.",
          ]
            .filter(Boolean)
            .join("\n"),
        );
      }

      // ---- replace -----------------------------------------------------------
      await tx`DELETE FROM public.mission_actor_entities`;
      await tx`DELETE FROM public.mission_actor_territories`;
      await tx`DELETE FROM public.mission_actor_signatories`;
      await tx`DELETE FROM public.mission_project_territories`;
      await tx`DELETE FROM public.mission_actors`;
      await tx`DELETE FROM public.mission_eea_signatories`;
      await tx`DELETE FROM public.mission_territories`;
      await tx`DELETE FROM public.mission_projects`;

      await inChunks(missionRows, (chunk) => tx`INSERT INTO public.mission_projects ${tx(chunk)}`);

      await inChunks(
        territories.map((t) => ({
          id: t.id,
          name: t.name,
          catalogue_name: t.catalogue_name,
          country: t.country,
          codes: t.codes,
          is_signatory: t.is_signatory,
          roles: t.roles,
          lat: t.lat,
          lon: t.lon,
        })),
        (chunk) => tx`INSERT INTO public.mission_territories ${tx(chunk)}`,
      );

      await inChunks(linkRows, (chunk) => tx`INSERT INTO public.mission_project_territories ${tx(chunk)}`);

      await inChunks(
        signatories.map((s, i) => ({
          id: signatoryIds[i].id,
          name: s.name,
          country: s.country,
          level: s.level,
          nuts: s.nuts,
          nuts_original: s.nuts_original,
          codes: s.codes,
        })),
        (chunk) => tx`INSERT INTO public.mission_eea_signatories ${tx(chunk)}`,
      );

      await inChunks(
        actors.map((a) => ({
          id: a.id,
          name: a.name,
          nature: toCode(NATURE_CODES, a.nature, `actor ${a.id} nature`),
          country: a.country,
          home_nuts3: a.home_nuts3,
          codes: a.codes,
          seats: a.seats,
          level: a.level,
          signatory: a.signatory,
          signatory_source: toCodeOrNull(SIGNATORY_SOURCE_CODES, a.signatory_source, `actor ${a.id} signatory_source`),
          nature_source: toCodeOrNull(NATURE_SOURCE_CODES, a.nature_source, `actor ${a.id} nature_source`),
        })),
        (chunk) => tx`INSERT INTO public.mission_actors ${tx(chunk)}`,
      );

      await inChunks(actorEntityRows, (chunk) => tx`INSERT INTO public.mission_actor_entities ${tx(chunk)}`);
      await inChunks(
        actors.flatMap((a) => a.annex_ids.map((t) => ({ actor_id: a.id, territory_id: t }))),
        (chunk) => tx`INSERT INTO public.mission_actor_territories ${tx(chunk)}`,
      );
      await inChunks(
        actors.flatMap((a) => a.eea_ids.map((e) => ({ actor_id: a.id, signatory_id: e }))),
        (chunk) => tx`INSERT INTO public.mission_actor_signatories ${tx(chunk)}`,
      );

      // data_sources is shared with cordis:push, which owns the 'cordis' cut-off date (the
      // day of the last push). meta.json's 'cordis' date is when the Lab downloaded CORDIS,
      // not when this database was loaded, so it is never used: the row is seeded from the
      // last committed push report and its date is never overwritten here.
      const sourceRows = meta.sources.map((s) => ({
        key: s.key,
        label: s.label,
        cutoff_date: s.key === "cordis" ? lastCordisPushDate(outDir) : (s.date ?? null),
        url: s.url ?? null,
        refresh: s.refresh ?? null,
      }));
      await tx`
        INSERT INTO public.data_sources ${tx(sourceRows)}
        ON CONFLICT (key) DO UPDATE SET
          label = EXCLUDED.label,
          url = EXCLUDED.url,
          refresh = EXCLUDED.refresh,
          cutoff_date = CASE
            WHEN public.data_sources.key = 'cordis' THEN public.data_sources.cutoff_date
            ELSE EXCLUDED.cutoff_date
          END
      `;

      // ---- verify inside the transaction -------------------------------------
      const rows = await tx<{ table: string; n: number }[]>`
        SELECT 'mission_projects' AS table, count(*)::int AS n FROM public.mission_projects
        UNION ALL SELECT 'mission_territories', count(*)::int FROM public.mission_territories
        UNION ALL SELECT 'mission_project_territories', count(*)::int FROM public.mission_project_territories
        UNION ALL SELECT 'mission_eea_signatories', count(*)::int FROM public.mission_eea_signatories
        UNION ALL SELECT 'mission_actors', count(*)::int FROM public.mission_actors
        UNION ALL SELECT 'mission_actor_entities', count(*)::int FROM public.mission_actor_entities
        UNION ALL SELECT 'mission_actor_territories', count(*)::int FROM public.mission_actor_territories
        UNION ALL SELECT 'mission_actor_signatories', count(*)::int FROM public.mission_actor_signatories
        UNION ALL SELECT 'data_sources', count(*)::int FROM public.data_sources
          WHERE key IN ${tx(meta.sources.map((s) => s.key))}
      `;
      counts = [...rows];
      const mismatches = counts.filter((c) => c.n !== expected[c.table as keyof typeof expected]);
      if (mismatches.length > 0) {
        throw new Error(
          "Row counts do not match the source files:\n" +
            mismatches.map((c) => `  ${c.table}: ${c.n}, expected ${expected[c.table as keyof typeof expected]}`).join("\n"),
        );
      }

      // ---- derived values: the views must reproduce what the Lab computed ------
      const viewTerritories = await tx<{ id: string; n_projects: number }[]>`
        SELECT id, n_projects FROM public.mission_territories_v
      `;
      const viewCount = new Map(viewTerritories.map((t) => [t.id, t.n_projects]));
      const badCounts = territories.filter((t) => t.n_projects !== null && viewCount.get(t.id) !== t.n_projects);
      if (badCounts.length > 0) {
        throw new Error(
          `mission_territories_v.n_projects disagrees with territories.json for ${badCounts.length} territories, ` +
            `e.g. ${badCounts.slice(0, 5).map((t) => `${t.id} (${viewCount.get(t.id)} vs ${t.n_projects})`).join(", ")}.`,
        );
      }

      // lifecycle legitimately moves on as projects end; report it, do not fail.
      const viewProjects = await tx<{ cordis_id: string; mission_name: string; lifecycle: string | null }[]>`
        SELECT cordis_id, mission_name, lifecycle FROM public.mission_projects_v
      `;
      const sourceLifecycle = new Map(missionProjects.map((m) => [m.cordis_id, m.lifecycle]));
      lifecycleChanges = viewProjects
        .filter((v) => v.lifecycle !== sourceLifecycle.get(v.cordis_id))
        .map((v) => ({ cordis_id: v.cordis_id, name: v.mission_name, source: sourceLifecycle.get(v.cordis_id) ?? null, now: v.lifecycle }));

      if (dryRun) throw new DryRunRollback();
    });
  } catch (error) {
    if (!(error instanceof DryRunRollback)) throw error;
  }

  const report = [
    `# Mission layer push ${stamp}${dryRun ? " (dry run, rolled back)" : ""}`,
    "",
    `Source: \`${dataDir}\``,
    `Target host: \`${(() => {
      try {
        return new URL(process.env.DATABASE_URL ?? "").hostname;
      } catch {
        return "unknown";
      }
    })()}\``,
    "",
    markdownTable(
      ["table", "rows", "expected"],
      counts.map((c) => [c.table, c.n, expected[c.table as keyof typeof expected]]),
    ),
    "",
    "## Lifecycle now different from the Barometer",
    "",
    "Derived from the CORDIS dates in mission_projects_v; expected to grow as projects end.",
    "",
    markdownTable(
      ["cordis_id", "project", "Barometer", "now"],
      lifecycleChanges.map((c) => [c.cordis_id, c.name, c.source ?? "", c.now ?? ""]),
    ),
    "",
  ].join("\n");
  const reportPath = await writeTextReport(
    outDir,
    `mission_push_${stamp}${dryRun ? "_dryrun" : ""}.md`,
    report,
  );

  console.log(
    dryRun
      ? "\nDRY RUN complete. Transaction rolled back; nothing was written to the database."
      : "\nMission layer committed.",
  );
  console.log(`Projects whose lifecycle differs from the Barometer (derived from CORDIS dates): ${lifecycleChanges.length}`);
  console.log("Row counts as seen inside the transaction (all match the source files):");
  for (const row of counts) console.log(`  ${row.table}: ${row.n}`);
  console.log(`Report: ${reportPath}`);

  await sql.end();
}

main().catch(async (err) => {
  console.error("Mission push failed:", err instanceof Error ? err.message : err);
  await sql.end().catch(() => undefined);
  process.exit(1);
});
