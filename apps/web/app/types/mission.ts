// EU Mission layer (Mission Barometer + EEA Charter signatories), read from Supabase through the
// views in packages/cordis/sql/05_mission_views.sql (cordisRepository.ts). The shapes match the
// Connected Action Lab's JSON files, plus the projects_cordis / entities_cordis uuids.

export type MissionProjectType = "RIA" | "IA" | "CSA" | "Cascade" | "MIP";

export interface MissionProject {
  /** projects_cordis.id (uuid): what the CORDIS tables' project rows carry as `id` */
  project_id: string;
  cordis_id: string;
  mission_name: string;
  project_type: MissionProjectType;
  funding_scheme: string;
  framework: "H2020" | "HORIZON";
  type_note: string | null;
  call_year: number | null;
  master_call: string;
  topic_code: string;
  topic_title: string;
  /** derived from the CORDIS start/end dates */
  lifecycle: "ongoing" | "ended" | "not started" | null;
  in_annex5: boolean;
  /** por qué el proyecto no tiene regiones en el anexo 5 (null si las tiene) */
  territory_note: string | null;
  n_authorities: number;
  n_demonstrators: number;
  n_replicators: number;
  n_signatory_authorities: number;
  n_countries_territories: number;
  n_territory_codes: number;
}

export interface MissionTerritory {
  id: string;
  name: string;
  /** nombre con que aparece en el Catálogo de proyectos 2026, si la revisión manual lo confirmó */
  catalogue_name: string | null;
  country: string | null;
  codes: string[];
  is_signatory: boolean;
  n_projects: number;
  roles: string[];
  lat: number | null;
  lon: number | null;
}

export interface ProjectTerritory {
  /** projects_cordis.id (uuid), or "MIP4Adapt" for the Mission's technical-assistance contract */
  project_id: string;
  /** CORDIS project identifier, null for MIP4Adapt */
  cordis_id: string | null;
  territory_id: string;
  code: string | null;
  code_system: "NUTS 2024" | "NUTS 2021 (UK)" | "SR 2024" | "none";
  level: number | null;
  role: "Demonstrator" | "Replicator" | null;
  is_signatory: boolean;
  cleaning: string;
}

export interface EeaSignatory {
  id: string;
  nuts: string;
  nuts_original: string;
  codes: string[];
  name: string;
  country: string;
  level: string;
}

/** Cut-off date and refresh cadence per data source (public.data_sources). */
export interface DataMeta {
  sources: { key: string; label: string; date: string | null; url?: string | null; refresh?: string | null }[];
}

/** Language-neutral codes stored in mission_actors.nature (packages/cordis/sql/03_mission_tables.sql). */
export type ActorNature =
  | "local_authority"
  | "regional_authority"
  | "national_authority"
  | "other_public_body"
  | "university"
  | "research_centre"
  | "company"
  | "ngo"
  | "other";

/** Unified organisation: Appendix 5 authority, EEA signatory and/or CORDIS partner. */
export interface Actor {
  id: string;
  name: string;
  nature: ActorNature;
  country: string | null;
  home_nuts3: string | null;
  /** códigos territoriales de la autoridad (anexo 5 y EEA) */
  codes: string[];
  /** NUTS-3 de la sede en CORDIS */
  seats: string[];
  level: number | null;
  signatory: boolean;
  signatory_source: "eea" | "annex5" | null;
  nature_source: "cordis" | "annex5" | "eea" | "review" | "rules" | null;
  annex_ids: string[];
  eea_ids: string[];
  /** CORDIS organisation identifiers */
  cordis_ids: string[];
  /** entities_cordis.id (uuid), same order as cordis_ids */
  entity_ids: string[];
  /** current CORDIS entity types of the linked organisations */
  cordis_types: string[];
}
