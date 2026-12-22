<template>
  <article class="absolute left-3 top-3 z-10 flex max-h-[calc(100%-24px)] w-[300px] flex-col gap-2 overflow-y-auto">
    <SidePanel
      :title="t('connectedViews.entitiesMap.risks')"
      :tot="riskOptions.length"
      :count_active="panelActiveRisks.size"
      :count_selected="selectedRisks.length"
    >
      <template #help>
        <CaHelp :title="t('connectedViews.entitiesMap.risks')" :w="260">
          <i18n-t keypath="connectedViews.entitiesMap.risksHelp" tag="span" scope="global">
            <template #any><strong>{{ t('connectedViews.entitiesMap.any') }}</strong></template>
            <template #and><strong>{{ t('connectedViews.entitiesMap.and') }}</strong></template>
          </i18n-t>
        </CaHelp>
      </template>
      <template #content>
        <ul>
          <li
            v-for="risk in riskOptions"
            :key="risk.id"
            class="cursor-pointer border-b border-neutral-lighter py-1 transition-colors duration-200"
            :class="[
              !selectableRisks.has(risk.name) ? 'opacity-40 text-neutral-dark' : 'hover:bg-warm-neutral-100',
              selectedRisks.includes(risk.name) ? 'bg-trust-blue-lightest font-semibold text-trust-blue-darkest' : '',
            ]"
            @click="toggleRisk(risk.name)"
          >
            {{ risk.name }}
          </li>
        </ul>
      </template>
    </SidePanel>

    <SidePanel
      :title="t('connectedViews.entitiesMap.themes')"
      :tot="themeOptions.length"
      :count_active="panelActiveThemes.size"
      :count_selected="selectedThemes.length"
    >
      <template #help>
        <CaHelp :title="t('connectedViews.entitiesMap.themes')" :w="260">
          {{ t('connectedViews.entitiesMap.themesHelp') }}
        </CaHelp>
      </template>
      <template #content>
        <ul>
          <li
            v-for="theme in themeOptions"
            :key="theme.id"
            class="cursor-pointer border-b border-neutral-lighter py-1 transition-colors duration-200"
            :class="[
              !selectableThemes.has(theme.name) ? 'opacity-40 text-neutral-dark' : 'hover:bg-warm-neutral-100',
              selectedThemes.includes(theme.name) ? 'bg-trust-blue-lightest font-semibold text-trust-blue-darkest' : '',
            ]"
            @click="toggleTheme(theme.name)"
          >
            {{ theme.name }}
          </li>
        </ul>
      </template>
    </SidePanel>

    <SidePanel
      :title="t('connectedViews.common.projects')"
      :tot="projectsWithSimpleEntities.length"
      :count_active="activeProjects.size"
      :count_selected="selectedProjects.length"
    >
      <template #help>
        <CaHelp :title="t('connectedViews.common.projects')" :w="260">
          {{ t('connectedViews.entitiesMap.projectsHelp') }}
        </CaHelp>
      </template>
      <template #content>
        <UInput
          v-model="projectSearch"
          icon="i-heroicons-magnifying-glass"
          size="sm"
          :placeholder="t('connectedViews.entitiesMap.searchProjects')"
          class="mb-2"
        />
        <ul v-if="displayedProjects.length">
          <li
            v-for="project in displayedProjects"
            :key="project.id"
            class="cursor-pointer border-b border-neutral-lighter py-1 transition-colors duration-200"
            :class="[
              !selectableProjects.has(project.id) ? 'opacity-40 text-neutral-dark' : 'hover:bg-warm-neutral-100',
              selectedProjects.includes(project.id) ? 'bg-trust-blue-lightest font-semibold text-trust-blue-darkest' : '',
            ]"
            @click="toggleProject(project.id)"
          >
            {{ project.acronym || project.title || project.id }}
          </li>
        </ul>
        <p v-else class="py-2 text-neutral-dark">{{ t('connectedViews.common.noMatches') }}</p>
      </template>
    </SidePanel>

    <SidePanel
      :title="t('connectedViews.entitiesMap.modeEntities')"
      :tot="entitiesWithProjects.length"
      :count_active="activeEntities.size"
      :count_selected="selectedEntities.length"
    >
      <template #help>
        <CaHelp :title="t('connectedViews.entitiesMap.modeEntities')" :w="260">
          <i18n-t keypath="connectedViews.entitiesMap.entitiesHelp" tag="span" scope="global">
            <template #mode><strong>{{ t('connectedViews.entitiesMap.modeEntities') }}</strong></template>
          </i18n-t>
        </CaHelp>
      </template>
      <template #content>
        <UInput
          v-model="entitySearch"
          icon="i-heroicons-magnifying-glass"
          size="sm"
          :placeholder="t('connectedViews.entitiesMap.searchEntities')"
          class="mb-2"
        />
        <ul v-if="displayedEntities.length">
          <li
            v-for="entity in displayedEntities"
            :key="entity.id"
            class="cursor-pointer border-b border-neutral-lighter py-1 transition-colors duration-200"
            :class="[
              !activeEntities.has(entity.id) ? 'opacity-40 text-neutral-dark' : 'hover:bg-warm-neutral-100',
              selectedEntities.includes(entity.id) ? 'bg-trust-blue-lightest font-semibold text-trust-blue-darkest' : '',
            ]"
            @click="toggleEntity(entity.id)"
          >
            {{ entity.short_name || entity.legal_name || entity.id }}
            <p class="text-2xs text-neutral-dark">
              {{ t('connectedViews.entitiesMap.entityLine', { n: entity.projectsCount, cost: entity.projectsTotalCost }) }}
            </p>
          </li>
        </ul>
        <p v-else class="py-2 text-neutral-dark">{{ t('connectedViews.common.noMatches') }}</p>
      </template>
    </SidePanel>
  </article>
</template>

<script setup lang="ts">
const { t } = useI18n();
import type { AuxClimateRisk, AuxTheme } from "~/types/cordis";
import type { EntityWithProjects, ProjectWithSimpleEntities } from "~/types/connectedCordis";
import { matchesSearch, sortByRelevance } from "~/utils/sortFilterList";

const props = defineProps<{
  riskOptions: AuxClimateRisk[];
  themeOptions: AuxTheme[];
  projectsWithSimpleEntities: ProjectWithSimpleEntities[];
  entitiesWithProjects: EntityWithProjects[];
  activeProjects: Set<string>;
  selectableProjects: Set<string>;
  activeEntities: Set<string>;
  selectableRisks: Set<string>;
  selectableThemes: Set<string>;
  panelActiveRisks: Set<string>;
  panelActiveThemes: Set<string>;
  selectedProjects: string[];
  selectedRisks: string[];
  selectedThemes: string[];
  selectedEntities: string[];
  toggleRisk: (name: string) => void;
  toggleTheme: (name: string) => void;
  toggleProject: (id: string) => void;
  toggleEntity: (id: string) => void;
}>();

const projectSearch = ref("");
const entitySearch = ref("");

const displayedProjects = computed(() => {
  const sorted = sortByRelevance(props.projectsWithSimpleEntities, {
    isActive: (project) => props.selectableProjects.has(project.id),
    isSelected: (project) => props.selectedProjects.includes(project.id),
    label: (project) => project.acronym || project.title || project.id,
  });

  return sorted.filter((project) =>
    matchesSearch(
      projectSearch.value,
      project.acronym,
      project.title,
      project.id
    )
  );
});

const displayedEntities = computed(() => {
  const sorted = sortByRelevance(props.entitiesWithProjects, {
    isActive: (entity) => props.activeEntities.has(entity.id),
    isSelected: (entity) => props.selectedEntities.includes(entity.id),
    label: (entity) => entity.short_name || entity.legal_name || entity.id,
  });

  return sorted.filter((entity) =>
    matchesSearch(
      entitySearch.value,
      entity.short_name,
      entity.legal_name,
      entity.id
    )
  );
});
</script>
