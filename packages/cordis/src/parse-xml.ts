import { mkdir, readdir, readFile, writeFile } from "node:fs/promises";
import { resolve } from "node:path";
import { stringify as csvStringify } from "csv-stringify/sync";
import { XMLParser } from "fast-xml-parser";
import {
  DEFAULT_CSV_DIR,
  DEFAULT_DOWNLOADS_DIR,
  DEFAULT_RISKS_CSV_PATH,
  DEFAULT_THEMES_CSV_PATH,
  getArgValue,
} from "./paths.js";
import { loadPdfCategories } from "./pdf-categories.js";
import {
  ENTITY_TYPE_LOOKUP,
  ENTITY_TYPES,
  FALLBACK_ENTITY_TYPE_NAME,
  RISKS,
  THEMES,
} from "./taxonomy.js";

type XmlNode = Record<string, unknown>;

export type ProjectCsvRow = {
  id: string;
  acronym: string;
  teaser: string;
  title: string;
  keywords: string;
  totalCost: number | "";
  ecMaxContribution: number | "";
  startDate: string;
  endDate: string;
  duration: number | "";
};

export type EntityCsvRow = {
  id: string;
  vatNumber: string;
  legalName: string;
  shortName: string;
  addressStreet: string;
  addressCity: string;
  addressPostalCode: string;
  addressCountry: string;
  addressUrl: string;
  addressGeolocation: string;
  organizationActivityType: string;
  relatedRegionName: string;
  relatedRegionNutsCode: string;
  relatedRegionIsoCode: string;
  relatedNutsCodeNutsCode: string;
};

export type ProjectEntityCsvRow = {
  projectId: string;
  entityId: string;
  type: string;
  order: number | "";
  totalCost: number | "";
  ecContribution: number | "";
  netEcContribution: number | "";
  sme: number;
  terminated: number;
};

const parser = new XMLParser({
  ignoreAttributes: false,
  attributeNamePrefix: "",
  removeNSPrefix: true,
  trimValues: true,
});

function toArray(value: unknown): XmlNode[] {
  if (!value) return [];
  if (Array.isArray(value)) return value as XmlNode[];
  return [value as XmlNode];
}

function asString(value: unknown): string {
  if (value === undefined || value === null) return "";
  return String(value);
}

/**
 * A few CORDIS organisation names arrive CSV-escaped inside the XML itself, e.g.
 * `"NATIONAL CENTER FOR SCIENTIFIC RESEARCH ""DEMOKRITOS"""` or `"NCSR ""D"""`.
 * Undo that layer: drop the wrapping quotes and turn each `""` back into `"`.
 */
function organisationName(value: unknown): string {
  let name = asString(value);
  if (!name.includes('""')) return name;
  if (name.length >= 2 && name.startsWith('"') && name.endsWith('"')) name = name.slice(1, -1);
  return name.replace(/""/g, '"');
}

function parseFloatSafe(value: unknown): number | "" {
  if (value === undefined || value === null || value === "") return "";
  const num = Number(String(value).replace(/,/g, ""));
  return Number.isFinite(num) ? num : "";
}

function hasText(value: unknown): boolean {
  return asString(value).trim().length > 0;
}

export type ParsedCordisCorpus = {
  projects: ProjectCsvRow[];
  entities: EntityCsvRow[];
  projectEntities: ProjectEntityCsvRow[];
  projectRisks: { projectId: string; riskId: number }[];
  projectThemes: { projectId: string; themeId: number }[];
  /** Non-fatal notes surfaced by the category loader and the entity merge. */
  warnings: string[];
};

export async function parseCordisXmlDirectory(
  downloadsDir: string,
  options: { risksCsvPath: string; themesCsvPath: string },
): Promise<ParsedCordisCorpus> {
  const files = (await readdir(downloadsDir)).filter((file) => file.endsWith(".xml"));
  if (files.length === 0) {
    throw new Error(`No XML files in ${downloadsDir}`);
  }

  const projectRecords: ProjectCsvRow[] = [];
  const entityRecords = new Map<string, EntityCsvRow>();
  const projectEntityRecords = new Map<string, ProjectEntityCsvRow>();
  const warnings: string[] = [];

  for (const file of files) {
    const xmlContent = await readFile(resolve(downloadsDir, file), "utf8");
    const projectData = (parser.parse(xmlContent) as { project?: XmlNode }).project;
    if (!projectData) {
      throw new Error(`${file}: missing <project> root`);
    }
    const projectId = asString(projectData.id);
    if (!projectId) {
      throw new Error(`${file}: missing project.id`);
    }

    const associations = (projectData.relations as XmlNode | undefined)?.associations as XmlNode | undefined;

    projectRecords.push({
      id: projectId,
      acronym: asString(projectData.acronym),
      teaser: asString(projectData.teaser),
      title: asString(projectData.title),
      keywords: asString(projectData.keywords),
      totalCost: parseFloatSafe(projectData.totalCost),
      ecMaxContribution: parseFloatSafe(projectData.ecMaxContribution),
      startDate: asString(projectData.startDate),
      endDate: asString(projectData.endDate),
      duration: parseFloatSafe(projectData.duration),
    });

    const organizations = toArray(associations?.organization);
    for (const organization of organizations) {
      const entityId = asString(organization.id);
      if (!entityId) continue;

      const categories = toArray(
        ((organization.relations as XmlNode | undefined)?.categories as XmlNode | undefined)?.category,
      );
      const activityCategory = categories.find(
        (category) => category.classification === "organizationActivityType",
      );
      const activityCode = asString(activityCategory?.code).toUpperCase();
      const resolvedEntityType =
        ENTITY_TYPE_LOOKUP.get(activityCode) ?? asString(activityCategory?.title);

      const regions = toArray(
        ((organization.relations as XmlNode | undefined)?.regions as XmlNode | undefined)?.region,
      );
      const relatedRegion = regions.find((region) => region.type === "relatedRegion");
      const relatedNuts = regions.find((region) => region.type === "relatedNutsCode");
      const address = organization.address as XmlNode | undefined;

      const candidate: EntityCsvRow = {
        id: entityId,
        vatNumber: asString(organization.vatNumber),
        legalName: organisationName(organization.legalName),
        shortName: organisationName(organization.shortName),
        addressStreet: asString(address?.street),
        addressCity: asString(address?.city),
        addressPostalCode: asString(address?.postalCode),
        addressCountry: asString(address?.country),
        addressUrl: asString(address?.url),
        addressGeolocation: asString(address?.geolocation),
        organizationActivityType: resolvedEntityType,
        relatedRegionName: asString(relatedRegion?.name),
        relatedRegionNutsCode: asString(relatedRegion?.nutsCode),
        relatedRegionIsoCode: asString(relatedRegion?.isoCode ?? relatedRegion?.euCode),
        relatedNutsCodeNutsCode: asString(relatedNuts?.nutsCode),
      };

      const existing = entityRecords.get(entityId);
      if (!existing) {
        entityRecords.set(entityId, candidate);
      } else {
        // The same organisation appears in several projects and the records are
        // not always equally complete, so fill blanks from later occurrences
        // instead of keeping whatever the first file happened to carry.
        for (const key of Object.keys(candidate) as (keyof EntityCsvRow)[]) {
          if (!hasText(existing[key]) && hasText(candidate[key])) {
            existing[key] = candidate[key];
          }
        }
      }

      // project_entities is keyed on (project_id, entity_id); the corpus does
      // contain a repeated pair, so collapse duplicates here rather than
      // relying on the loader's ON CONFLICT.
      projectEntityRecords.set(`${projectId}|${entityId}`, {
        projectId,
        entityId,
        type: asString(organization.type),
        order: parseFloatSafe(organization.order),
        totalCost: parseFloatSafe(organization.totalCost),
        ecContribution: parseFloatSafe(organization.ecContribution),
        netEcContribution: parseFloatSafe(organization.netEcContribution),
        sme: organization.sme === "true" || organization.sme === true ? 1 : 0,
        terminated: organization.terminated === "true" || organization.terminated === true ? 1 : 0,
      });
    }

  }

  const categories = await loadPdfCategories({
    risksCsvPath: options.risksCsvPath,
    themesCsvPath: options.themesCsvPath,
    knownProjectIds: projectRecords.map((project) => project.id),
  });
  warnings.push(...categories.warnings);

  return {
    projects: projectRecords,
    entities: [...entityRecords.values()],
    projectEntities: [...projectEntityRecords.values()],
    projectRisks: categories.projectRisks.map(({ projectId, categoryId }) => ({
      projectId,
      riskId: categoryId,
    })),
    projectThemes: categories.projectThemes.map(({ projectId, categoryId }) => ({
      projectId,
      themeId: categoryId,
    })),
    warnings,
  };
}

async function writeCsv(
  csvDir: string,
  filename: string,
  records: Record<string, unknown>[],
  columns: string[],
) {
  const csv = csvStringify(records, { header: true, columns });
  await writeFile(resolve(csvDir, filename), csv);
}

export async function writeCordisCsvs(
  csvDir: string,
  parsed: Awaited<ReturnType<typeof parseCordisXmlDirectory>>,
) {
  await mkdir(csvDir, { recursive: true });

  await writeCsv(csvDir, "projects_cordis.csv", parsed.projects as unknown as Record<string, unknown>[], [
    "id",
    "acronym",
    "teaser",
    "title",
    "keywords",
    "totalCost",
    "ecMaxContribution",
    "startDate",
    "endDate",
    "duration",
  ]);
  await writeCsv(csvDir, "entities_cordis.csv", parsed.entities as unknown as Record<string, unknown>[], [
    "id",
    "vatNumber",
    "legalName",
    "shortName",
    "addressStreet",
    "addressCity",
    "addressPostalCode",
    "addressCountry",
    "addressUrl",
    "addressGeolocation",
    "organizationActivityType",
    "relatedRegionName",
    "relatedRegionNutsCode",
    "relatedRegionIsoCode",
    "relatedNutsCodeNutsCode",
  ]);
  await writeCsv(csvDir, "project_entities.csv", parsed.projectEntities as unknown as Record<string, unknown>[], [
    "projectId",
    "entityId",
    "type",
    "order",
    "totalCost",
    "ecContribution",
    "netEcContribution",
    "sme",
    "terminated",
  ]);
  await writeCsv(csvDir, "project_risks.csv", parsed.projectRisks as unknown as Record<string, unknown>[], [
    "projectId",
    "riskId",
  ]);
  await writeCsv(csvDir, "project_themes.csv", parsed.projectThemes as unknown as Record<string, unknown>[], [
    "projectId",
    "themeId",
  ]);
  await writeCsv(
    csvDir,
    "aux_climate_risks.csv",
    RISKS.map(({ id, name }) => ({ id, name })),
    ["id", "name"],
  );
  await writeCsv(
    csvDir,
    "aux_themes.csv",
    THEMES.map(({ id, name }) => ({ id, name })),
    ["id", "name"],
  );
  await writeCsv(
    csvDir,
    "aux_entity_types.csv",
    ENTITY_TYPES.map(({ name }) => ({ name })),
    ["name"],
  );
}

async function main() {
  const downloadsDir = getArgValue("--downloadsDir") ?? DEFAULT_DOWNLOADS_DIR;
  const csvDir = getArgValue("--csvDir") ?? DEFAULT_CSV_DIR;
  const risksCsvPath = getArgValue("--risksCsv") ?? DEFAULT_RISKS_CSV_PATH;
  const themesCsvPath = getArgValue("--themesCsv") ?? DEFAULT_THEMES_CSV_PATH;

  const parsed = await parseCordisXmlDirectory(resolve(downloadsDir), {
    risksCsvPath: resolve(risksCsvPath),
    themesCsvPath: resolve(themesCsvPath),
  });
  await writeCordisCsvs(resolve(csvDir), parsed);

  for (const warning of parsed.warnings) {
    console.warn(`WARN  ${warning}`);
  }
  console.log(
    [
      "CSV export completed:",
      `  projects:         ${parsed.projects.length}`,
      `  entities:         ${parsed.entities.length}`,
      `  project_entities: ${parsed.projectEntities.length}`,
      `  project_risks:    ${parsed.projectRisks.length}`,
      `  project_themes:   ${parsed.projectThemes.length}`,
      `Files written to ${csvDir}`,
    ].join("\n"),
  );
}

const isDirectRun = process.argv[1]?.endsWith("parse-xml.ts") || process.argv[1]?.endsWith("parse-xml.js");
if (isDirectRun) {
  main().catch((error) => {
    console.error(error);
    process.exit(1);
  });
}
