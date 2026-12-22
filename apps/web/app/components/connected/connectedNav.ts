/** Labels and descriptions live in i18n: connectedViews.nav.<key>.label / .description */
export interface ConnectedNavItem {
  key: string
  to: string
  icon?: string
  glyph?: string
  n?: string
}

export const connectedNav: ConnectedNavItem[] = [
  {
    key: 'overview',
    to: '/connected',
    icon: 'i-lucide-home',
    glyph: '◇',
    n: '00',
  },
  {
    key: 'dashboard',
    to: '/connected/dashboard',
    icon: 'i-lucide-layout-dashboard',
    glyph: '▦',
    n: '01',
  },
  {
    key: 'entitiesMap',
    to: '/connected/EntitiesMap',
    icon: 'i-lucide-map',
    glyph: '◉',
    n: '02',
  },
  {
    key: 'network',
    to: '/connected/PrjEntConnected',
    icon: 'i-lucide-network',
    glyph: '⌗',
    n: '03',
  },
  {
    key: 'umap',
    to: '/connected/ProjectsUmapNew',
    icon: 'i-lucide-scatter-chart',
    glyph: '✸',
    n: '04',
  },
  {
    key: 'territories',
    to: '/connected/territories',
    icon: 'i-lucide-map-pin',
    glyph: '⬢',
    n: '05',
  },
  {
    key: 'links',
    to: '/connected/links',
    icon: 'i-lucide-git-compare-arrows',
    glyph: '⇄',
    n: '06',
  },
]
