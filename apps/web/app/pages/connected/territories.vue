<template>
  <div class="bg-neutral-lightest">
    <CaPageHeader
      n="05"
      :kicker="t('connectedViews.nav.territories.label').toUpperCase()"
      :title="t('connectedViews.nav.territories.label')"
      :intro="t('connectedViews.territories.intro')"
      :help-title="t('connectedViews.common.readingThisPage')"
      :help="t('connectedViews.territories.help')"
    />

    <div class="mx-auto w-full max-w-[1920px] px-7 py-7 pb-24">
      <div v-if="!ready" class="h-[70vh]"><USkeleton class="h-full w-full" /></div>

      <template v-else>
        <!-- headline figures (Mission vocabulary); follow the project-type filter and the selected area -->
        <div v-if="profile" class="mb-2 flex items-center gap-3 font-mono text-[11px] text-neutral-dark">
          <i18n-t keypath="connectedViews.territories.indicatorsFor" tag="span" scope="global">
            <template #name><strong class="text-neutral-darkest">{{ profile.name.toUpperCase() }}</strong></template>
            <template #id>{{ profile.id }}</template>
          </i18n-t>
          <button type="button" class="font-bold tracking-[0.1em] text-community-pink-dark" @click="selected = null">{{ t('connectedViews.territories.showAll') }}</button>
        </div>
        <div class="stats mb-6 grid w-full grid-cols-2 border-l border-t border-neutral-darkest bg-neutral-lightest md:grid-cols-3 2xl:grid-cols-6">
          <div v-for="s in statCells" :key="s.label" class="border-b border-r border-neutral-darkest px-5 py-4">
            <span class="block font-display text-4xl font-bold text-neutral-darkest">{{ s.value.toLocaleString("en-US") }}</span>
            <span class="block font-mono text-2xs font-semibold tracking-[0.16em] text-neutral-darkest">{{ s.label }}</span>
            <span class="mt-0.5 block font-sans text-[11px] leading-snug text-neutral-dark">{{ s.sub }}</span>
          </div>
        </div>

        <p class="-mt-3 mb-6 max-w-[1100px] font-sans text-[12px] leading-snug text-neutral-dark">
          <strong class="font-semibold text-neutral-darkest">{{ t('connectedViews.territories.aboutTitle') }}</strong>
          {{ t('connectedViews.territories.aboutBody') }}
        </p>

        <!-- controls -->
        <div class="mb-4 flex flex-wrap items-end gap-x-6 gap-y-3 border border-neutral-darkest bg-neutral-lightest p-4">
          <div>
            <span class="mb-1.5 block font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.level') }}</span>
            <div class="flex border border-neutral-darkest">
              <button
                v-for="(l, i) in levels"
                :key="l.id"
                type="button"
                class="px-3 py-1.5 font-mono text-[11px] font-bold tracking-[0.08em] transition-colors"
                :class="[i ? 'border-l border-neutral-darkest' : '', level === l.id ? 'bg-neutral-darkest text-neutral-lightest' : 'text-neutral-dark hover:bg-neutral-lighter']"
                @click="setLevel(l.id)"
              >
                {{ l.label }}
              </button>
            </div>
          </div>
          <div class="relative w-[280px]">
            <span class="mb-1.5 block font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.find') }}</span>
            <UInput v-model="query" variant="editorial" :placeholder="t('connectedViews.territories.findPlaceholder')" class="w-full" />
            <ul v-if="searchResults.length" class="absolute left-0 right-0 top-full z-30 max-h-72 overflow-y-auto border border-neutral-darkest bg-neutral-lightest shadow-lg">
              <li v-for="r in searchResults" :key="r.kind + r.id">
                <button type="button" class="flex w-full items-baseline gap-2 px-2 py-1.5 text-left hover:bg-warm-neutral-100" @click="pickResult(r)">
                  <span class="text-[12px] text-neutral-darkest">{{ r.label }}</span>
                  <span class="ml-auto shrink-0 font-mono text-[10px] text-neutral-dark">{{ r.sub }}</span>
                </button>
              </li>
            </ul>
          </div>
          <div>
            <span class="mb-1.5 block font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.projectType') }}</span>
            <div class="flex flex-wrap gap-1.5">
              <button
                v-for="mt in MISSION_TYPES"
                :key="mt.code"
                type="button"
                class="inline-flex items-center gap-1.5 border px-2 py-1 font-mono text-[11px] transition-colors"
                :class="types.includes(mt.code) ? 'border-neutral-darkest bg-neutral-darkest text-neutral-lightest' : 'border-neutral-light text-neutral-darkest hover:border-neutral-darkest'"
                @click="toggleType(mt.code)"
              >
                <span class="h-2 w-2" :style="{ background: mt.color }" />{{ mt.code }}
              </button>
            </div>
          </div>
          <div>
            <span class="mb-1.5 block font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.roleOfTerritory') }}</span>
            <div class="flex border border-neutral-darkest">
              <button
                v-for="(r, i) in roleOptions"
                :key="r.id"
                type="button"
                class="px-2.5 py-1.5 font-mono text-[10px] font-bold tracking-[0.08em] transition-colors"
                :class="[i ? 'border-l border-neutral-darkest' : '', role === r.id ? 'bg-neutral-darkest text-neutral-lightest' : 'text-neutral-dark hover:bg-neutral-lighter']"
                @click="role = r.id"
              >
                {{ r.label }}
              </button>
            </div>
          </div>
          <div>
            <span class="mb-1.5 block font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.entities') }}</span>
            <div class="flex flex-wrap gap-1.5">
              <button
                v-for="g in NATURE_GROUPS"
                :key="g.id"
                type="button"
                class="border px-2 py-1 font-mono text-[11px] transition-colors"
                :class="natures.includes(g.id) ? 'border-neutral-darkest bg-neutral-darkest text-neutral-lightest' : 'border-neutral-light text-neutral-darkest hover:border-neutral-darkest'"
                @click="toggleNature(g.id)"
              >
                {{ t(`connectedViews.mission.natureGroup.${g.id}`) }}
              </button>
            </div>
          </div>
        </div>

        <div class="grid grid-cols-1 gap-6 xl:grid-cols-[minmax(0,1fr)_440px]">
          <!-- map -->
          <div class="relative h-[78vh] min-h-[640px] overflow-hidden border border-neutral-darkest">
            <MissionTerritoryMap
              :features="features"
              :fills="fills"
              :signatories="signatoryRegions"
              :selected-region="selected"
              :describe="describeRegion"
              :flows="mapFlows"
              :dim="mapFlows.length > 0"
              :inset-right="legendOpen ? 240 : 0"
              @select-region="selectRegion"
            />
            <!-- C · flows from the selected territory -->
            <div v-if="selected && flowData" class="absolute left-3 top-3 z-10 max-w-[360px] border border-neutral-darkest bg-neutral-lightest p-3">
              <div class="mb-2 flex items-center gap-2">
                <span class="font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.flows') }}</span>
                <div class="ml-auto flex border border-neutral-darkest">
                  <button
                    v-for="(f, i) in flowModes"
                    :key="f.id"
                    type="button"
                    class="px-2 py-1 font-mono text-[10px] font-bold tracking-[0.06em] transition-colors"
                    :class="[i ? 'border-l border-neutral-darkest' : '', flowMode === f.id ? 'bg-neutral-darkest text-neutral-lightest' : 'text-neutral-dark hover:bg-neutral-lighter']"
                    @click="flowMode = f.id"
                  >
                    {{ f.label }}
                  </button>
                </div>
              </div>
              <p v-if="flowMode !== 'none'" class="flex items-start gap-2 text-[11px] leading-snug text-neutral-darkest" :class="flowMode === 'in' ? 'opacity-40' : ''">
                <span class="mt-1 h-0.5 w-5 shrink-0" :style="{ background: FLOW_OUT }" />
                <span><strong>{{ t('connectedViews.territories.flowOut') }}</strong> {{ t('connectedViews.territories.flowOutText', { projects: t('connectedViews.territories.nProjects', { n: flowData.summary.outProjects }, flowData.summary.outProjects), areas: t('connectedViews.territories.nOtherAreas', { n: flowData.summary.outAreas }, flowData.summary.outAreas), countries: t('connectedViews.territories.nCountries', { n: flowData.summary.outCountries }, flowData.summary.outCountries) }) }}</span>
              </p>
              <p v-if="flowMode !== 'none'" class="mt-1 flex items-start gap-2 text-[11px] leading-snug text-neutral-darkest" :class="flowMode === 'out' ? 'opacity-40' : ''">
                <span class="mt-1 h-0.5 w-5 shrink-0" :style="{ background: FLOW_IN }" />
                <span><strong>{{ t('connectedViews.territories.flowIn') }}</strong> {{ t('connectedViews.territories.flowInText', { projects: t('connectedViews.territories.nProjects', { n: flowData.summary.inProjects }, flowData.summary.inProjects), areas: t('connectedViews.territories.nOtherAreas', { n: flowData.summary.inAreas }, flowData.summary.inAreas), countries: t('connectedViews.territories.nCountries', { n: flowData.summary.inCountries }, flowData.summary.inCountries) }, flowData.summary.inProjects) }}</span>
              </p>
              <p v-if="flowMode !== 'none'" class="mt-1.5 border-t border-neutral-lighter pt-1 text-[10px] leading-snug text-neutral-dark">{{ t('connectedViews.territories.flowNote') }}</p>
            </div>
            <div v-if="legendOpen" class="absolute right-3 top-3 z-10 w-[270px] border border-neutral-darkest bg-neutral-lightest/95 p-3">
              <div class="mb-2 flex items-start gap-2">
                <span class="font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.legendTitle') }}</span>
                <button type="button" class="ml-auto font-mono text-[10px] font-bold tracking-[0.08em] text-neutral-dark hover:text-neutral-darkest" :aria-label="t('connectedViews.territories.hideLegend')" @click="legendOpen = false">{{ t('connectedViews.territories.hide') }}</button>
              </div>
              <div class="flex flex-col gap-1">
                <span v-for="c in legendItems" :key="c.id" class="flex items-start gap-2">
                  <span class="mt-0.5 h-3 w-5 shrink-0 border border-neutral-light" :style="c.style" />
                  <span class="font-mono text-[11px] leading-snug text-neutral-darkest">{{ c.label }}</span>
                  <span class="ml-auto pl-2 font-mono text-[11px] text-neutral-dark">{{ c.n }}</span>
                </span>
              </div>
              <p class="mt-2 border-t border-neutral-lighter pt-1.5 font-sans text-[11px] leading-snug text-neutral-dark">
                <i18n-t keypath="connectedViews.territories.legendNote" tag="span" scope="global">
                  <template #rla><em>{{ t('connectedViews.territories.legendRla') }}</em></template>
                  <template #partners><em>{{ t('connectedViews.territories.legendPartners') }}</em></template>
                  <template #level>{{ level === 3 ? "NUTS 3" : "NUTS 2" }}</template>
                </i18n-t>
              </p>
            </div>
            <button
              v-else
              type="button"
              class="absolute right-3 top-3 z-10 border border-neutral-darkest bg-neutral-lightest px-2.5 py-1.5 font-mono text-[10px] font-bold tracking-[0.12em] text-neutral-darkest hover:bg-neutral-lighter"
              @click="legendOpen = true"
            >
              {{ t('connectedViews.territories.showLegend') }}
            </button>
            <span class="absolute bottom-3 left-3 z-10 max-w-[60%] bg-neutral-lightest/90 px-1.5 py-0.5 font-sans text-[12px] text-neutral-darkest">
              {{ t('connectedViews.territories.activitySummary', { total: (T.stats.value.both + T.stats.value.projects + T.stats.value.partners).toLocaleString("en-US"), rla: (T.stats.value.both + T.stats.value.projects).toLocaleString("en-US"), partners: T.stats.value.partners.toLocaleString("en-US") }) }}
            </span>
            <span class="absolute bottom-3 right-3 z-10 font-mono text-2xs text-neutral-dark">{{ t('connectedViews.territories.zoomHint') }}</span>
          </div>

          <!-- territory profile -->
          <aside class="flex max-h-[78vh] min-h-[640px] flex-col overflow-y-auto border border-neutral-darkest bg-neutral-lightest">
            <div v-if="!profile" class="p-5">
              <span class="mb-2 block font-mono text-2xs font-bold tracking-[0.16em] text-neutral-dark">{{ t('connectedViews.territories.profileTitle') }}</span>
              <p class="font-sans text-[13px] leading-snug text-neutral-dark">
                {{ t('connectedViews.territories.profileEmpty') }}
              </p>
            </div>
            <template v-else>
              <header class="sticky top-0 z-10 flex items-start gap-2 border-b border-neutral-darkest bg-neutral-lightest p-4">
                <div class="min-w-0 flex-1">
                  <div class="font-mono text-sm font-bold">{{ profile.name }}</div>
                  <div class="mt-0.5 flex items-center gap-2 font-mono text-2xs text-neutral-dark">
                    {{ profile.id }} · {{ level === 3 ? "NUTS-3" : "NUTS-2" }}
                    <span v-if="profile.profile" class="inline-flex items-center gap-1"><span class="h-2.5 w-3.5 border border-neutral-light" :style="CLS[profile.profile.cls].style" />{{ t(`connectedViews.territories.cls.${profile.profile.cls}.short`) }}</span>
                  </div>
                </div>
                <button type="button" class="font-mono text-2xs font-bold tracking-[0.1em] text-community-pink-dark" @click="selected = null">{{ t('connectedViews.common.clear') }}</button>
              </header>

              <!-- 1 projects -->
              <section class="border-b border-neutral-darkest p-4">
                <h3 class="mb-2 font-mono text-2xs font-bold tracking-[0.16em] text-neutral-darkest">{{ t('connectedViews.territories.s1', { n: profile.projectsHere.length }) }}</h3>
                <p v-if="!profile.projectsHere.length" class="text-[12px] text-neutral-dark">{{ t('connectedViews.territories.s1Empty') }}</p>
                <ul>
                  <li v-for="p in profile.projectsHere" :key="p.project" class="border-b border-neutral-lighter py-1.5">
                    <button type="button" class="inline-flex items-center gap-1.5 font-mono text-[11px] font-bold hover:underline" @click="openMission(p.project)">
                      <span class="h-2 w-2 shrink-0" :style="{ background: missionTypeColor(T.projectType(p.project)) }" />
                      {{ projectName(p.project) }}
                      <span class="font-normal text-neutral-dark">{{ T.projectType(p.project) }}</span>
                    </button>
                    <span v-for="l in p.links" :key="l.territory_id" class="block pl-3.5 text-[12px] leading-snug text-neutral-darkest">
                      {{ territoryLabel(l.territory_id) }}
                      <span class="font-mono text-[10px] text-neutral-dark">· {{ roleLabel(l.role) }}</span>
                    </span>
                  </li>
                </ul>
                <template v-if="profile.projectsAbove.length">
                  <h4 class="mb-1 mt-3 font-mono text-[10px] font-bold tracking-[0.14em] text-neutral-dark">{{ t('connectedViews.territories.s1Above', { n: profile.projectsAbove.length }) }}</h4>
                  <p class="mb-1 text-[11px] leading-snug text-neutral-dark">{{ t('connectedViews.territories.s1AboveNote') }}</p>
                  <ul>
                    <li v-for="p in profile.projectsAbove" :key="p.project" class="py-0.5 text-[12px] leading-snug">
                      <button type="button" class="font-mono text-[11px] font-bold hover:underline" @click="openMission(p.project)">{{ projectName(p.project) }}</button>
                      <span class="text-neutral-dark"> · {{ p.links.map((l) => `${territoryLabel(l.territory_id)} · ${roleLabel(l.role)}`).join("; ") }}</span>
                    </li>
                  </ul>
                </template>
              </section>

              <!-- 2 signatories -->
              <section class="border-b border-neutral-darkest p-4">
                <h3 class="mb-2 font-mono text-2xs font-bold tracking-[0.16em] text-neutral-darkest">{{ t('connectedViews.territories.s2', { n: profile.signatoriesHere.length }) }}</h3>
                <p v-if="!profile.signatoriesHere.length" class="text-[12px] text-neutral-dark">{{ t('connectedViews.territories.s2Empty') }}</p>
                <ul>
                  <li v-for="a in profile.signatoriesHere" :key="a.id" class="flex items-start gap-2 border-b border-neutral-lighter py-1.5">
                    <span class="min-w-0 flex-1">
                      <button type="button" class="text-left text-[12px] text-neutral-darkest" :class="a.cordis_ids.length ? 'hover:underline' : 'cursor-default'" @click="openActor(a)">{{ a.name }}</button>
                      <span class="block font-mono text-[10px] text-neutral-dark">{{ natureLabel(a.nature) }}</span>
                    </span>
                    <span class="shrink-0 border px-1 font-mono text-[9px] font-bold" :class="takesPart(a) ? 'border-neutral-darkest' : 'border-neutral-light text-neutral-dark'">{{ signRole(a) }}</span>
                  </li>
                </ul>
                <template v-if="profile.signatoriesAbove.length">
                  <h4 class="mb-1 mt-3 font-mono text-[10px] font-bold tracking-[0.14em] text-neutral-dark">{{ t('connectedViews.territories.s2Above', { n: profile.signatoriesAbove.length }) }}</h4>
                  <ul>
                    <li v-for="a in profile.signatoriesAbove" :key="a.id" class="flex gap-2 py-0.5 text-[12px]">
                      <span class="flex-1">{{ a.name }} <span class="font-mono text-[10px] text-neutral-dark">· {{ natureLabel(a.nature) }}</span></span>
                      <span class="shrink-0 font-mono text-[9px] font-bold text-neutral-dark">{{ signRole(a) }}</span>
                    </li>
                  </ul>
                </template>
              </section>

              <!-- 3 entities taking part -->
              <section class="p-4">
                <h3 class="mb-2 font-mono text-2xs font-bold tracking-[0.16em] text-neutral-darkest">{{ t('connectedViews.territories.s3') }}</h3>
                <div class="mb-2 flex border border-neutral-darkest">
                  <button
                    v-for="(tab, i) in partTabs"
                    :key="tab.id"
                    type="button"
                    class="flex-1 px-2 py-1.5 font-mono text-[10px] font-bold tracking-[0.08em] transition-colors"
                    :class="[i ? 'border-l border-neutral-darkest' : '', partTab === tab.id ? 'bg-neutral-darkest text-neutral-lightest' : 'text-neutral-dark hover:bg-neutral-lighter']"
                    @click="partTab = tab.id"
                  >
                    {{ tab.label }} · {{ tab.id === "here" ? profile.partHere.length : profile.partElsewhere.length }}
                  </button>
                </div>
                <p class="mb-1 text-[11px] leading-snug text-neutral-dark">
                  {{ partTab === "here" ? t('connectedViews.territories.s3Here') : t('connectedViews.territories.s3Elsewhere') }}
                </p>
                <ul v-if="partTab === 'here'">
                  <li v-for="x in profile.partHere" :key="x.actor.id" class="border-b border-neutral-lighter py-1.5">
                    <button type="button" class="text-left text-[12px] text-neutral-darkest" :class="x.actor.cordis_ids.length ? 'hover:underline' : 'cursor-default'" @click="openActor(x.actor)">{{ x.actor.name }}</button>
                    <span class="block font-mono text-[10px] text-neutral-dark">
                      {{ natureLabel(x.actor.nature) }}<template v-if="x.actor.signatory"> · {{ t('connectedViews.territories.signatoryWord') }}</template>
                    </span>
                    <span v-if="x.partner.length" class="block text-[11px] leading-snug"><span class="font-mono text-[10px] font-bold">{{ t('connectedViews.territories.partnerTag') }}</span> {{ x.partner.map(projectName).join(", ") }}</span>
                    <span v-if="x.territory.length" class="block text-[11px] leading-snug"><span class="font-mono text-[10px] font-bold">{{ t('connectedViews.territories.territoryTag') }}</span> {{ territoryList(x.territory) }}</span>
                  </li>
                  <li v-if="!profile.partHere.length" class="text-[12px] text-neutral-dark">{{ t('connectedViews.territories.none') }}.</li>
                </ul>
                <ul v-else>
                  <li v-for="x in profile.partElsewhere" :key="x.actor.id" class="border-b border-neutral-lighter py-1.5">
                    <button type="button" class="text-left text-[12px] text-neutral-darkest" :class="x.actor.cordis_ids.length ? 'hover:underline' : 'cursor-default'" @click="openActor(x.actor)">{{ x.actor.name }}</button>
                    <span class="block font-mono text-[10px] text-neutral-dark">{{ natureLabel(x.actor.nature) }}<template v-if="x.actor.signatory"> · {{ t('connectedViews.territories.signatoryWord') }}</template></span>
                    <span class="block text-[11px] leading-snug">
                      <template v-for="(p, i) in x.projects" :key="p.project">{{ i ? "; " : "" }}{{ projectName(p.project) }} <span class="font-mono text-[10px] text-neutral-dark">{{ p.countries.join(" ") || t('connectedViews.territories.noRegions') }}</span></template>
                    </span>
                  </li>
                  <li v-if="!profile.partElsewhere.length" class="text-[12px] text-neutral-dark">{{ t('connectedViews.territories.none') }}.</li>
                </ul>
              </section>
            </template>
          </aside>
        </div>

        <!-- D · small multiples -->
        <CaCard class="mt-6" :title="t('connectedViews.territories.layersTitle')" body-class="p-4">
          <template #help>
            <CaHelp :title="t('connectedViews.territories.layersHelpTitle')" :w="320">
              {{ t('connectedViews.territories.layersHelp', { unit: level === 3 ? t('connectedViews.territories.unitNuts3') : t('connectedViews.territories.unitNuts2') }) }}
            </CaHelp>
          </template>
          <MissionSmallMultiples
            :features="features"
            :profiles="T.profiles.value"
            :selected="selected"
            :unit="level === 3 ? 'NUTS-3' : 'NUTS-2'"
            :names="T.regionName.value"
            @select="selectRegion"
          />
        </CaCard>

        <!-- entities table -->
        <CaCard class="mt-6" :title="profile ? t('connectedViews.territories.entitiesOf', { name: profile.name }) : t('connectedViews.territories.allEntities')" body-class="p-0">
          <template #help>
            <CaHelp :title="t('connectedViews.territories.tableHelpTitle')" :w="320">
              {{ t('connectedViews.territories.tableHelp') }}
            </CaHelp>
          </template>
          <template #right>
            <label v-if="profile" class="flex cursor-pointer items-center gap-2 font-mono text-2xs text-neutral-dark">
              <input v-model="tableAbove" type="checkbox" class="accent-neutral-darkest" />
              {{ t('connectedViews.territories.includeAbove') }}
            </label>
          </template>
          <div class="flex flex-wrap items-center gap-3 border-b border-neutral-darkest px-5 py-3">
            <div class="flex border border-neutral-darkest">
              <button
                v-for="(r, i) in roleFilters"
                :key="r.id"
                type="button"
                class="px-2.5 py-1.5 font-mono text-[10px] font-bold tracking-[0.08em] transition-colors"
                :class="[i ? 'border-l border-neutral-darkest' : '', roleFilter === r.id ? 'bg-neutral-darkest text-neutral-lightest' : 'text-neutral-dark hover:bg-neutral-lighter']"
                @click="roleFilter = r.id"
              >
                {{ r.label }} · {{ roleCounts[r.id] }}
              </button>
            </div>
            <select v-if="!profile" v-model="country" class="border border-neutral-darkest bg-neutral-lightest px-2 py-1.5 font-mono text-[11px]">
              <option value="">{{ t('connectedViews.territories.allCountries') }}</option>
              <option v-for="c in countries" :key="c" :value="c">{{ c }}</option>
            </select>
            <UInput v-model="tableQuery" variant="editorial" :placeholder="t('connectedViews.territories.filterByName')" class="w-[220px]" />
            <span class="ml-auto font-mono text-[11px] text-neutral-dark">{{ t('connectedViews.territories.nEntities', { n: tableRows.length.toLocaleString("en-US") }, tableRows.length) }}</span>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full text-left text-[12px]">
              <thead class="font-mono text-[10px] text-neutral-dark">
                <tr class="border-b border-neutral-darkest">
                  <th class="px-5 py-2 font-normal tracking-[0.12em]">{{ t('connectedViews.territories.col.entity') }}</th>
                  <th class="px-3 py-2 font-normal tracking-[0.12em]">{{ t('connectedViews.territories.col.nature') }}</th>
                  <th class="px-3 py-2 font-normal tracking-[0.12em]">{{ t('connectedViews.territories.col.basedIn') }}</th>
                  <th class="px-3 py-2 text-center font-normal tracking-[0.12em]">{{ t('connectedViews.territories.col.signs') }}</th>
                  <th class="px-3 py-2 text-right font-normal tracking-[0.12em]" :title="t('connectedViews.territories.col.partnerHereTitle')">{{ t('connectedViews.territories.col.partnerHere') }}</th>
                  <th class="px-3 py-2 text-right font-normal tracking-[0.12em]" :title="t('connectedViews.territories.col.partnerElsewhereTitle')">{{ t('connectedViews.territories.col.partnerElsewhere') }}</th>
                  <th class="px-3 py-2 text-right font-normal tracking-[0.12em]">{{ t('connectedViews.territories.col.demonstrator') }}</th>
                  <th class="px-3 py-2 text-right font-normal tracking-[0.12em]">{{ t('connectedViews.territories.col.replicator') }}</th>
                  <th class="px-5 py-2 text-right font-normal tracking-[0.12em]" :title="t('connectedViews.territories.col.noRoleTitle')">{{ t('connectedViews.territories.col.noRole') }}</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="r in tableRows.slice(0, tableLimit)" :key="r.actor.id" class="border-b border-neutral-lighter align-top">
                  <td class="px-5 py-1.5">
                    <button type="button" class="text-left" :class="r.actor.cordis_ids.length ? 'hover:underline' : 'cursor-default'" @click="openActor(r.actor)">{{ r.actor.name }}</button>
                    <span v-if="r.above" class="ml-1 font-mono text-[9px] text-neutral-dark">{{ t('connectedViews.territories.regionalNational') }}</span>
                  </td>
                  <td class="px-3 py-1.5 font-mono text-[11px]">{{ natureLabel(r.actor.nature) }}</td>
                  <td class="px-3 py-1.5 font-mono text-[11px]">
                    <button v-for="h in r.home" :key="h.code" type="button" class="mr-1 hover:underline" :title="h.name ?? ''" @click="selectCode(h.code)">{{ h.code }}</button>
                    <span v-if="!r.home.length" class="text-neutral-dark">{{ r.actor.country ?? "—" }}</span>
                  </td>
                  <td class="px-3 py-1.5 text-center font-mono text-[11px]">{{ r.actor.signatory ? "✓" : "" }}</td>
                  <td class="px-3 py-1.5 text-right font-mono text-[12px] tabular-nums">{{ r.partnerHere || "" }}</td>
                  <td class="px-3 py-1.5 text-right font-mono text-[12px] tabular-nums">{{ r.partnerElsewhere || "" }}</td>
                  <td class="px-3 py-1.5 text-right font-mono text-[12px] tabular-nums">{{ r.demonstrator || "" }}</td>
                  <td class="px-3 py-1.5 text-right font-mono text-[12px] tabular-nums">{{ r.replicator || "" }}</td>
                  <td class="px-5 py-1.5 text-right font-mono text-[12px] tabular-nums">{{ r.territoryOther || "" }}</td>
                </tr>
              </tbody>
            </table>
          </div>
          <div v-if="tableRows.length > tableLimit" class="border-t border-neutral-darkest px-5 py-3">
            <button type="button" class="font-mono text-2xs font-bold tracking-[0.1em] text-trust-blue-darkest" @click="tableLimit += 100">{{ t('connectedViews.territories.showMore') }}</button>
          </div>
        </CaCard>

        <MissionAnnexCards class="mt-6" />
      </template>

      <CaProjectDetailModal v-model:open="isOpen" :project-id="projectId" @select-entity="onSelectEntityFromProject" />
      <CaEntityDetailModal v-model:open="isEntityOpen" :entity-id="entityId" />
    </div>
  </div>
</template>

<script setup lang="ts">
import type { Actor, ProjectTerritory } from "~/types/mission";
import { MISSION_TYPES, missionTypeColor } from "~/utils/missionTypes";
import {
  MIP4ADAPT,
  NATURE_GROUPS,
  natureGroupOf,
  type NatureGroup,
  type ProfileClass,
  type Role,
  type RoleFilter,
  type TerritoryLevel,
} from "~/composables/useTerritoryProfiles";

definePageMeta({ layout: "connected" });
const { t } = useI18n();
useHead({ title: () => `${t("connectedViews.nav.territories.label")} · Connected Action Lab` });
/** actor nature codes (mission_actors.nature) shown in the current language; the stored code is unchanged */
const natureLabel = (code: string) => t(`connectedViews.mission.nature.${code}`);

const { isOpen, projectId, openProject, closeProject } = useProjectDetailModal();
const { isOpen: isEntityOpen, entityId, openEntity } = useEntityDetailModal();
function onSelectEntityFromProject(id: string) {
  closeProject();
  openEntity(id);
}

// --- filters ---
const level = ref<TerritoryLevel>(3);
const types = ref<string[]>([]);
const role = ref<Role>("all");
const natures = ref<NatureGroup[]>([]);
const levels: { id: TerritoryLevel; label: string }[] = [
  { id: 3, label: "NUTS-3" },
  { id: 2, label: "NUTS-2" },
];
const roleOptions = computed<{ id: Role; label: string }[]>(() => [
  { id: "all", label: t('connectedViews.territories.all') },
  { id: "Demonstrator", label: t('connectedViews.mission.roleName.Demonstrator').toUpperCase() },
  { id: "Replicator", label: t('connectedViews.mission.roleName.Replicator').toUpperCase() },
]);
const toggleType = (c: string) => (types.value = types.value.includes(c) ? types.value.filter((x) => x !== c) : [...types.value, c]);
const toggleNature = (g: NatureGroup) => (natures.value = natures.value.includes(g) ? natures.value.filter((x) => x !== g) : [...natures.value, g]);

const T = useTerritoryProfiles({ level, types, role, natures });
const ready = T.ready;
const features = T.features;
const missionById = T.missionById;
const territoryById = T.territoryById;
const { projectName, takesPart, regionProfile, actorRow, territoryLabel } = T;

// --- map ---
// Labels: connectedViews.territories.cls.<class>.short / .label
const CLS: Record<ProfileClass, { color: string; style: Record<string, string> }> = {
  both: { color: "#7945ab", style: { background: "#7945ab" } },
  projects: { color: "#cab1e8", style: { background: "#cab1e8" } },
  partners: { color: "#9a908e", style: { background: "#9a908e" } },
  none: { color: "#f6f3ef", style: { background: "#f6f3ef" } },
};
const fills = computed(() => {
  const m = new Map<string, string>();
  for (const [id, p] of T.profiles.value) if (p.cls !== "none") m.set(id, CLS[p.cls].color);
  return m;
});
const signatoryRegions = computed(() => new Set([...T.profiles.value].filter(([, p]) => p.signatories.size).map(([id]) => id)));
const legendItems = computed(() => {
  const s = T.stats.value;
  return [
    { id: "both", label: t('connectedViews.territories.cls.both.label'), style: CLS.both.style, n: s.both },
    { id: "projects", label: t('connectedViews.territories.cls.projects.label'), style: CLS.projects.style, n: s.projects },
    { id: "partners", label: t('connectedViews.territories.cls.partners.label'), style: CLS.partners.style, n: s.partners },
    { id: "sig", label: t('connectedViews.territories.legendSignatory'), style: { border: "1.5px dashed #403339", background: "#f6f3ef" }, n: s.withSignatories },
  ];
});
const selected = ref<string | null>(null);
const legendOpen = ref(true);
function selectRegion(id: string) {
  selected.value = selected.value === id ? null : id;
}
function setLevel(l: TerritoryLevel) {
  if (l === level.value) return;
  const s = selected.value;
  level.value = l;
  selected.value = s ? (l === 2 ? s.slice(0, 4) : null) : null;
}
function selectCode(code: string) {
  if (code.length < 4) return;
  if (code.length === 4 && level.value === 3) level.value = 2;
  selected.value = code.slice(0, level.value === 3 ? 5 : 4);
}
function describeRegion(id: string) {
  const p = T.profiles.value.get(id);
  if (!p) return [t('connectedViews.territories.tip.none')];
  return [
    `${t('connectedViews.mission.count.rlas', { n: p.rlas.size }, p.rlas.size)} · ${t('connectedViews.territories.tip.missionProjects', { n: p.projects.size }, p.projects.size)}`,
    t('connectedViews.territories.tip.partnersHere', { n: p.partners.size }, p.partners.size),
    t('connectedViews.mission.count.signatories', { n: p.signatories.size }, p.signatories.size),
  ];
}

// --- C · flows ---
const FLOW_OUT = "#3d3436";
const FLOW_IN = "#7945ab";
const flowModes = computed(() => [
  { id: "both" as const, label: t('connectedViews.territories.flowMode.both') },
  { id: "out" as const, label: t('connectedViews.territories.flowMode.out') },
  { id: "in" as const, label: t('connectedViews.territories.flowMode.in') },
  { id: "none" as const, label: t('connectedViews.territories.flowMode.none') },
]);
const flowMode = ref<"both" | "out" | "in" | "none">("both");
const flowData = computed(() => (selected.value ? T.flowsFor(selected.value) : null));
const mapFlows = computed(() => {
  const f = flowData.value;
  if (!f || flowMode.value === "none") return [];
  return [
    ...(flowMode.value !== "in" ? f.out.map((x) => ({ ...x, color: FLOW_OUT })) : []),
    ...(flowMode.value !== "out" ? f.in.map((x) => ({ ...x, color: FLOW_IN })) : []),
  ];
});

// --- profile ---
const profile = computed(() => (selected.value ? regionProfile(selected.value) : null));
const partTabs = computed(() => [
  { id: "here" as const, label: t('connectedViews.territories.here') },
  { id: "elsewhere" as const, label: t('connectedViews.territories.elsewhere') },
]);
const partTab = ref<"here" | "elsewhere">("here");
const roleLabel = (r: string | null) => (r === "Demonstrator" || r === "Replicator" ? t(`connectedViews.mission.roleName.${r}`).toLowerCase() : t('connectedViews.territories.roleNotGiven'));
function territoryList(ls: ProjectTerritory[]) {
  const seen = new Map<string, Set<string>>();
  for (const l of ls) {
    const k = projectName(l.project_id);
    if (!seen.has(k)) seen.set(k, new Set());
    seen.get(k)!.add(roleLabel(l.role));
  }
  return [...seen.entries()].map(([p, rs]) => `${p} (${[...rs].join(", ")})`).join(", ");
}
function signRole(a: Actor) {
  const p = T.participation.value.get(a.id);
  const parts: string[] = [];
  if (p?.partner.length) parts.push(t('connectedViews.territories.partnerTag'));
  if (p?.territory.length) parts.push(t('connectedViews.territories.territoryTag'));
  return parts.length ? `${t('connectedViews.territories.signsTag')} + ${parts.join(" + ")}` : t('connectedViews.territories.signsOnly');
}
function openMission(id: string) {
  if (id !== MIP4ADAPT) openProject(id);
}
function openActor(a: Actor) {
  if (a.entity_ids.length) openEntity(a.entity_ids[0]!);
}

// --- search ---
const query = ref("");
const norm = (s: string) => s.normalize("NFKD").replace(/[̀-ͯ]/g, "").toLowerCase();
const searchResults = computed(() => {
  const q = norm(query.value.trim());
  if (q.length < 2) return [];
  const out: { kind: "region" | "actor"; id: string; label: string; sub: string; code: string | null }[] = [];
  for (const [id, name] of T.regionName.value) {
    if (id.length !== (level.value === 3 ? 5 : 4)) continue;
    if (norm(name).includes(q) || id.toLowerCase() === q) out.push({ kind: "region", id, label: name, sub: id, code: id });
    if (out.length >= 6) break;
  }
  for (const a of T.payload.value?.actors ?? []) {
    if (!norm(a.name).includes(q)) continue;
    const code = T.areaOf(a)[0] ?? null;
    out.push({ kind: "actor", id: a.id, label: a.name, sub: `${natureLabel(a.nature)} · ${code ?? a.country ?? ""}`, code });
    if (out.length >= 14) break;
  }
  return out;
});
function pickResult(r: { code: string | null }) {
  if (r.code) selectCode(r.code);
  query.value = "";
}

// --- table ---
const roleFilters = computed<{ id: RoleFilter; label: string }[]>(() => [
  { id: "all", label: t('connectedViews.territories.all') },
  { id: "both", label: t('connectedViews.territories.roleFilter.both') },
  { id: "signs", label: t('connectedViews.territories.roleFilter.signs') },
  { id: "takes", label: t('connectedViews.territories.roleFilter.takes') },
]);
const roleFilter = ref<RoleFilter>("all");
const country = ref("");
const tableQuery = ref("");
const tableAbove = ref(true);
const tableLimit = ref(100);
watch([selected, roleFilter, country, tableQuery, natures, types, role], () => (tableLimit.value = 100));

const actorsCount = computed(() => T.payload.value?.actors.length ?? 0);
const countries = computed(() => [...new Set((T.payload.value?.actors ?? []).map((a) => a.country).filter(Boolean) as string[])].sort());
const scopeActors = computed(() => {
  const p = profile.value;
  if (p) return [...p.actorsHere.map((a) => ({ a, above: false })), ...(tableAbove.value ? p.actorsAbove.map((a) => ({ a, above: true })) : [])];
  return (T.payload.value?.actors ?? []).filter((a) => T.actorAllowed(a) && (!country.value || a.country === country.value)).map((a) => ({ a, above: false }));
});
const scopeRows = computed(() =>
  scopeActors.value
    .map(({ a, above }) => ({ ...actorRow(a), above }))
    .filter((r) => r.role !== "all")
);
const roleCounts = computed(() => {
  const c: Record<RoleFilter, number> = { all: scopeRows.value.length, both: 0, signs: 0, takes: 0 };
  for (const r of scopeRows.value) c[r.role]++;
  return c;
});
const tableRows = computed(() => {
  const q = norm(tableQuery.value.trim());
  return scopeRows.value
    .filter((r) => roleFilter.value === "all" || r.role === roleFilter.value)
    .filter((r) => !q || norm(r.actor.name).includes(q))
    .sort(
      (a, b) =>
        Number(a.above) - Number(b.above) ||
        b.partnerHere + b.partnerElsewhere + b.demonstrator + b.replicator + b.territoryOther - (a.partnerHere + a.partnerElsewhere + a.demonstrator + a.replicator + a.territoryOther) ||
        a.actor.name.localeCompare(b.actor.name)
    );
});

// --- figures ---
// Two sets of indicators: the whole map (Mission vocabulary) and a chosen territory
// (what happens here, who is from here and who it connects with).
// Nature-group counts use connectedViews.mission.natureCount.<group> (plural forms).
const statCells = computed(() => {
  const p = profile.value;
  if (!p) {
    const h = T.headline(null);
    return [
      { label: t('connectedViews.territories.stat.engaged'), value: h.engaged, sub: t('connectedViews.territories.stat.engagedSub', { n: h.engagedResearch.toLocaleString("en-US") }) },
      { label: t('connectedViews.territories.stat.signatories'), value: h.signatories, sub: t('connectedViews.territories.stat.signatoriesSub', { engaged: h.signatoriesEngaged.toLocaleString("en-US"), notYet: (h.signatories - h.signatoriesEngaged).toLocaleString("en-US") }) },
      { label: t('connectedViews.territories.stat.technical'), value: h.technicalAssistance, sub: "MIP4Adapt, Pathways2Resilience, CLIMAAX" },
      { label: t('connectedViews.territories.stat.demonstrators'), value: h.demonstrators, sub: t('connectedViews.territories.stat.inIA') },
      { label: t('connectedViews.territories.stat.replicators'), value: h.replicators, sub: t('connectedViews.territories.stat.inIA') },
      { label: t('connectedViews.territories.stat.partners'), value: h.partners, sub: t('connectedViews.territories.stat.partnersSub') },
    ];
  }
  const h = T.headline(p.id);
  const rlas = p.profile?.rlas.size ?? 0;
  const byNature = new Map<string, number>();
  for (const a of p.actorsHere) {
    if (!T.participation.value.get(a.id)?.partner.length) continue;
    const g = natureGroupOf(a.nature);
    byNature.set(g, (byNature.get(g) ?? 0) + 1);
  }
  const natureLine = [...byNature.entries()].sort((a, b) => b[1] - a[1]).map(([g, n]) => t(`connectedViews.mission.natureCount.${g}`, { n }, n)).join(" · ");
  const f = flowData.value;
  return [
    { label: t('connectedViews.territories.stat.projectsHere'), value: p.projectsHere.length, sub: t('connectedViews.territories.stat.projectsHereSub', { n: p.projectsAbove.length }) },
    { label: t('connectedViews.territories.stat.engaged'), value: rlas, sub: `${t('connectedViews.territories.stat.nDemonstrators', { n: h.demonstrators }, h.demonstrators)} · ${t('connectedViews.territories.stat.nReplicators', { n: h.replicators }, h.replicators)} · ${t('connectedViews.territories.stat.nTechnical', { n: h.technicalAssistance })}` },
    { label: t('connectedViews.territories.stat.signatories'), value: h.signatories, sub: t('connectedViews.territories.stat.signatoriesHereSub', { engaged: h.signatoriesEngaged, notYet: h.signatories - h.signatoriesEngaged, above: p.signatoriesAbove.length }) },
    { label: t('connectedViews.territories.stat.partnersHere'), value: h.partners, sub: natureLine || t('connectedViews.territories.none') },
    { label: t('connectedViews.territories.stat.elsewhere'), value: p.partElsewhere.length, sub: t('connectedViews.territories.stat.elsewhereSub', { n: p.partHere.length }) },
    { label: t('connectedViews.territories.stat.linked'), value: f?.summary.outAreas ?? 0, sub: f ? t('connectedViews.territories.stat.linkedSub', { countries: f.summary.outCountries, areas: f.summary.inAreas }) : "" },
  ];
});
</script>
