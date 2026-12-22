export interface EntityRow {
  id: string;
  vat_number: string | null;
  legal_name: string | null;
  short_name: string | null;
  address_street: string | null;
  address_city: string | null;
  address_postal_code: string | null;
  address_country: string | null;
  address_url: string | null;
  address_geolocation: string | null;
  organization_activity_type_id: number | null;
  related_region_name: string | null;
  related_region_nuts_code: string | null;
  related_region_iso_code: string | null;
  related_nuts_code_nuts_code: string | null;
  // Virtual
  projects_labels?: string[];
}

export interface ProjectRow {
  id: string;
  acronym: string | null;
  teaser: string | null;
  title: string | null;
  keywords: string | null;
  total_cost: number | null;
  ec_max_contribution: number | null;
  start_date: string | null;
  end_date: string | null;
  duration: number | null;
  risks: string | null;
  themes: string | null;
  // Virtual fields (not stored in DB)
  themes_labels?: string[];
  risks_labels?: string[];
  entities_labels?: string[];
}

export interface AuxClimateRisk {
  id: number;
  name: string;
}

export interface AuxTheme {
  id: number;
  name: string;
}

export interface AuxEntityType {
  id: number;
  name: string;
}

export interface CordisProjectDetailProject {
  id: string;
  cordisId: string | null;
  acronym: string;
  title: string;
  teaser: string;
  keywords: string;
  totalCost: number | null;
  ecMaxContribution: number | null;
  startDate: string | null;
  endDate: string | null;
  duration: number | null;
}

export interface CordisProjectDetailEntity {
  id: string;
  type: string | null;
  entityOrder: number | null;
  totalCost: number | null;
  ecContribution: number | null;
  netEcContribution: number | null;
  sme: number | null;
  terminated: number | null;
  legalName: string | null;
  shortName: string | null;
  addressCountry: string | null;
  organizationActivityType: string | null;
}

export interface CordisProjectDetail {
  project: CordisProjectDetailProject;
  risks: AuxClimateRisk[];
  themes: AuxTheme[];
  entities: CordisProjectDetailEntity[];
}

export interface CordisEntityDetailEntity {
  id: string;
  vatNumber: string | null;
  legalName: string | null;
  shortName: string | null;
  addressStreet: string | null;
  addressCity: string | null;
  addressPostalCode: string | null;
  addressCountry: string | null;
  addressUrl: string | null;
  addressGeolocation: string | null;
  organizationActivityType: string | null;
  relatedRegionName: string | null;
  relatedRegionNutsCode: string | null;
  relatedRegionIsoCode: string | null;
  relatedNutsCodeNutsCode: string | null;
}

export interface CordisEntityDetailProject {
  projectId: string;
  type: string | null;
  entityOrder: number | null;
  totalCost: number | null;
  ecContribution: number | null;
  netEcContribution: number | null;
  sme: number | null;
  terminated: number | null;
  title: string | null;
  acronym: string | null;
  startDate: string | null;
  endDate: string | null;
  projectTotalCost: number | null;
  projectEcMaxContribution: number | null;
}

export interface CordisEntityDetail {
  entity: CordisEntityDetailEntity;
  projects: CordisEntityDetailProject[];
  projectCount: number;
}

