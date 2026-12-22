<template>
  <div class="bg-neutral-lightest">
    <CaPageHeader
      n="02"
      :kicker="t('connectedViews.nav.entitiesMap.label').toUpperCase()"
      :title="t('connectedViews.nav.entitiesMap.label')"
      :intro="t('connectedViews.entitiesMap.intro')"
      :help-title="t('connectedViews.entitiesMap.helpTitle')"
      :help="t('connectedViews.entitiesMap.help')"
    />

    <div class="mx-auto w-full max-w-[1920px]  mb-24">
      <div class="relative h-[70vh] min-h-[640px] overflow-hidden">
        <div v-if="!ready" class="absolute inset-0 flex items-center justify-center">
          <USkeleton class="h-full w-full" />
        </div>

        <template v-else-if="indexes">
          <div class="absolute inset-0">
            <EntitiesMapCanvas
              :entities="mapEntities"
              :nuts-features="mapNutsFeatures"
              :hovered-nuts-id="hoveredNutsId"
              :selected-nuts-ids="selectedNutsIds"
              :selected-entity-ids="selectedEntities"
              :selection-mode="selectionMode"
              :active-region-ids="[...activeRegions]"
              :active-entity-ids="[...activeEntities]"
              @hover-nuts="hoveredNutsId = $event"
              @toggle-nuts="toggleNuts"
              @toggle-entity="toggleEntity"
              @select-entity="openEntity"
            />
          </div>

          <div
            v-if="ready"
            class="absolute bottom-3 left-[4.25rem] z-10 flex gap-1 rounded-md bg-neutral-lightest/90 p-1 shadow backdrop-blur-sm"
          >
            <UButton
              size="sm"
              :variant="selectionMode === 'nuts' ? 'solid' : 'ghost'"
              :color="selectionMode === 'nuts' ? 'primary' : 'neutral'"
              @click="selectionMode = 'nuts'"
            >
              NUTS3
            </UButton>
            <UButton
              size="sm"
              :variant="selectionMode === 'entities' ? 'solid' : 'ghost'"
              :color="selectionMode === 'entities' ? 'primary' : 'neutral'"
              @click="selectionMode = 'entities'"
            >
              {{ t('connectedViews.entitiesMap.modeEntities') }}
            </UButton>
          </div>

          <EntitiesMapFilters
            :risk-options="riskOptions"
            :theme-options="themeOptions"
            :projects-with-simple-entities="projectsWithSimpleEntities"
            :entities-with-projects="mapEntities"
            :active-projects="activeProjects"
            :selectable-projects="selectableProjects"
            :active-entities="activeEntities"
            :selectable-risks="selectableRisks"
            :selectable-themes="selectableThemes"
            :panel-active-risks="panelActiveRisks"
            :panel-active-themes="panelActiveThemes"
            :selected-projects="selectedProjects"
            :selected-risks="selectedRisks"
            :selected-themes="selectedThemes"
            :selected-entities="selectedEntities"
            :toggle-risk="toggleRisk"
            :toggle-theme="toggleTheme"
            :toggle-project="toggleProject"
            :toggle-entity="toggleEntity"
          />

          <EntitiesMapNutsPanel
            v-model:min-entities-per-nuts="minEntitiesPerNuts"
            :regions="indexes.regions"
            :active-regions="activeRegions"
            :selected-nuts-ids="selectedNutsIds"
            :hovered-nuts-id="hoveredNutsId"
            :hovered-entities-count="hoveredEntities.length"
            :entity-count-by-region="entityCountByRegion"
            :max-entities-per-nuts="maxEntityCountPerNuts"
            :get-nuts-name-by-id="geo.getNutsNameById"
            :toggle-nuts="toggleNuts"
          />
        </template>

        <UAlert
          v-else-if="error"
          color="error"
          variant="soft"
          class="absolute inset-4"
          :title="t('connectedViews.entitiesMap.loadError')"
          :description="String(error)"
        />

        <UButton
          v-if="ready"
          icon="i-heroicons-information-circle"
          color="primary"
          size="lg"
          square
          class="absolute bottom-4 right-4 z-50 shadow-lg"
          @click="showInfoModal = true"
        >
          <span class="sr-only">{{ t('connectedViews.entitiesMap.info') }}</span>
        </UButton>
      </div>
    </div>

    <UModal v-model:open="showInfoModal" :title="t('connectedViews.entitiesMap.info')" class="w-[90vw] max-w-5xl">
      <template #body>
        <UTabs v-model="selectedInfoTab" :items="infoModalTabs">
          <template #without-geolocation>
            <div class="mt-4 max-h-[60vh] overflow-y-auto">
              <UTable
                :data="entitiesWithoutGeolocation"
                :columns="infoColumns"
                :empty="t('connectedViews.entitiesMap.emptyGeo')"
              />
            </div>
          </template>
          <template #without-projects>
            <div class="mt-4 max-h-[60vh] overflow-y-auto">
              <UTable
                :data="entitiesWithoutProjects"
                :columns="infoColumns"
                :empty="t('connectedViews.entitiesMap.emptyProjects')"
              />
            </div>
          </template>
          <template #without-nuts>
            <div class="mt-4 max-h-[60vh] overflow-y-auto">
              <UTable
                :data="entitiesWithoutNuts"
                :columns="infoNutsColumns"
                :empty="t('connectedViews.entitiesMap.emptyNuts')"
              />
            </div>
          </template>
        </UTabs>
      </template>
    </UModal>

    <CaEntityDetailModal v-model:open="isEntityOpen" :entity-id="entityId" />
  </div>
</template>

<script lang="ts" setup>
definePageMeta({ layout: "connected" });

const { t } = useI18n();

const { isOpen: isEntityOpen, entityId, openEntity } = useEntityDetailModal();
const { indexes, ready, error, geo } = useConnectedCordisIndexes();

const filters = useEntitiesMapFilters(indexes);

const {
  selectedProjects,
  selectedRisks,
  selectedThemes,
  selectedEntities,
  selectedNutsIds,
  hoveredNutsId,
  selectionMode,
  minEntitiesPerNuts,
  maxEntityCountPerNuts,
  entityCountByRegion,
  mapEntities,
  regionsMatchingEntityCount,
  entitiesWithProjects,
  projectsWithSimpleEntities,
  riskOptions,
  themeOptions,
  activeProjects,
  selectableProjects,
  activeEntities,
  activeRegions,
  selectableRisks,
  selectableThemes,
  panelActiveRisks,
  panelActiveThemes,
  hoveredEntities,
  entitiesWithoutGeolocation,
  entitiesWithoutProjects,
  entitiesWithoutNuts,
  toggleRisk,
  toggleTheme,
  toggleProject,
  toggleEntity,
  toggleNuts,
} = filters;

type NutsMapFeature = {
  properties: { NUTS_ID: string; NUTS_NAME: string };
  geometry: GeoJSON.Geometry;
};

const nutsFeatures = computed(
  () => (geo.nutsGeo.value?.features ?? []) as NutsMapFeature[]
);

const mapNutsFeatures = computed(() => {
  const allowed = regionsMatchingEntityCount.value;
  if (!allowed) return nutsFeatures.value;
  return nutsFeatures.value.filter((feature) => allowed.has(feature.properties.NUTS_ID));
});

const showInfoModal = ref(false);
const selectedInfoTab = ref("without-geolocation");

const infoColumns = computed(() => [
  { accessorKey: "id", header: "ID" },
  { accessorKey: "legal_name", header: t('connectedViews.entitiesMap.col.legalName') },
  { accessorKey: "short_name", header: t('connectedViews.entitiesMap.col.shortName') },
  { accessorKey: "address_country", header: t('connectedViews.entitiesMap.col.country') },
  { accessorKey: "projectsCount", header: t('connectedViews.common.projects') },
  { accessorKey: "projectsTotalCost", header: t('connectedViews.entitiesMap.col.totalCost') },
]);

const infoNutsColumns = computed(() => [
  ...infoColumns.value,
  { accessorKey: "related_nuts_code_nuts_code", header: t('connectedViews.entitiesMap.col.nutsCode') },
  { accessorKey: "related_region_nuts_code", header: t('connectedViews.entitiesMap.col.regionNutsCode') },
]);

const infoModalTabs = computed(() => [
  {
    label: t('connectedViews.entitiesMap.tab.geo', { n: entitiesWithoutGeolocation.value.length }),
    value: "without-geolocation",
    slot: "without-geolocation",
  },
  {
    label: t('connectedViews.entitiesMap.tab.nuts', { n: entitiesWithoutNuts.value.length }),
    value: "without-nuts",
    slot: "without-nuts",
  },
  {
    label: t('connectedViews.entitiesMap.tab.projects', { n: entitiesWithoutProjects.value.length }),
    value: "without-projects",
    slot: "without-projects",
  },
]);
</script>
