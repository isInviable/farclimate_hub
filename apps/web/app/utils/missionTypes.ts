// Mission project typology (MIP4Adapt Barometer, appendix 4).
// short / long are the English fallbacks; the UI shows connectedViews.missionTypes.<code>.short / .long.
import type { MissionProjectType } from "~/types/mission";

export const MISSION_TYPES: { code: MissionProjectType; short: string; long: string; color: string; cordis: boolean }[] = [
  { code: "RIA", short: "Research", long: "Research and Innovation Action: new knowledge and methods", color: "#249489", cordis: true },
  { code: "IA", short: "Demonstration", long: "Innovation Action: solutions tested and demonstrated in regions", color: "#0f4fc4", cordis: true },
  { code: "Cascade", short: "Technical support", long: "Technical and financial support to regions through cascade funding", color: "#fc4b08", cordis: true },
  { code: "CSA", short: "Coordination", long: "Coordination and Support Action", color: "#86592b", cordis: true },
  // MIP4Adapt: its own category with a single project; a service contract, not a Horizon project (not in CORDIS)
  {
    code: "MIP",
    short: "Mission support",
    long: "Mission Implementation Platform (MIP4Adapt): the official support mechanism of the EU Mission on Adaptation to Climate Change. A service contract, not a Horizon project, so it is not in CORDIS",
    color: "#5f7f1a",
    cordis: false,
  },
];

/** types with CORDIS data (partner, topic and risk views) */
export const CORDIS_TYPES = MISSION_TYPES.filter((t) => t.cordis);
/** the single project of the MIP category */
export const MIP4ADAPT_ID = "MIP4Adapt";

const byCode = new Map(MISSION_TYPES.map((t) => [t.code, t]));

/** vue-i18n's t, passed in by the component */
export type Translate = (key: string, named?: Record<string, unknown>) => string;

function translated(t: Translate | undefined, key: string, fallback: string) {
  if (!t) return fallback;
  const out = t(key);
  return out === key ? fallback : out;
}

export function missionTypeShort(code: string | null | undefined, t?: Translate) {
  const m = code ? byCode.get(code as MissionProjectType) : undefined;
  return m ? translated(t, `connectedViews.missionTypes.${m.code}.short`, m.short) : "—";
}

export function missionTypeLong(code: string | null | undefined, t?: Translate) {
  const m = code ? byCode.get(code as MissionProjectType) : undefined;
  return m ? translated(t, `connectedViews.missionTypes.${m.code}.long`, m.long) : "—";
}

export function missionTypeLabel(code: string | null | undefined, t?: Translate) {
  const m = code ? byCode.get(code as MissionProjectType) : undefined;
  return m ? `${m.code} · ${missionTypeShort(m.code, t)}` : "—";
}

/** lifecycle is a fixed code from mission_projects_v ('not started' | 'ongoing' | 'ended'); unknown values show as they are */
export function lifecycleLabel(value: string | null | undefined, t?: Translate) {
  if (!value) return "—";
  return translated(t, `connectedViews.lifecycle.${value.replace(/\s+/g, "_")}`, value);
}

export function missionTypeColor(code: string | null | undefined) {
  const t = code ? byCode.get(code as MissionProjectType) : undefined;
  return t?.color ?? "#9f999c";
}

export function missionTypeInfo(code: string | null | undefined) {
  return code ? byCode.get(code as MissionProjectType) ?? null : null;
}
