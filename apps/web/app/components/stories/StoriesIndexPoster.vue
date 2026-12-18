<script setup lang="ts">
type StoryIndexCard = {
  slug: string;
  name: string;
  line: string;
};

defineProps<{
  wordmark: string[];
  subtitle: string;
  paragraphs: string[];
  image: string;
  comingSoon: string;
  cards: StoryIndexCard[];
}>();

// Photos removed: each card shows a gradient box sampled from the tones of the
// original portraits (dark B&W backgrounds, top -> bottom).
const cardStyles = [
  { gradient: "linear-gradient(180deg, #1e1e1e 0%, #232323 50%, #464646 100%)", nameClass: "text-adapt-orange" },
  { gradient: "linear-gradient(180deg, #1e1e1e 0%, #242423 50%, #2f2f2f 100%)", nameClass: "text-adapt-sea" },
  { gradient: "linear-gradient(180deg, #1e1e1e 0%, #2a2a29 50%, #373736 100%)", nameClass: "text-adapt-yellow" },
  { gradient: "linear-gradient(180deg, #1e1e1e 0%, #232323 50%, #464646 100%)", nameClass: "text-adapt-orange" },
];
</script>

<template>
  <div class="bg-adapt-paper">
    <section class="relative bg-[#0040C6] flex flex-col items-center">
      <div class="grid grid-cols-6 container  mx-auto bg-no-repeat" :style="`background-image: url(${image}); background-size:contain; background-position: top-left;`">
        <div class="col-span-3">
        
        </div>
        <div class="relative col-span-2 flex items-center py-10">
          
          <div
            class="flex flex-col justify-center gap-6 px-8 text-white"
          >
            <h1
              class="font-adapt-heavy text-5xl leading-[0.9] text-adapt-yellow"
            >
              <span v-for="line in wordmark" :key="line" class="block">{{
                line
              }}</span>
            </h1>
            <p class="font-adapt-title text-4xl leading-none">
              {{ subtitle }}
            </p>
            <div
              class="flex flex-col gap-4 font-adapt-body text-base leading-relaxed ml-16"
            >
              <p v-for="paragraph in paragraphs" :key="paragraph">
                {{ paragraph }}
              </p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="grid grid-cols-1 bg-adapt-foam lg:grid-cols-4">
      <!--
        Links are disabled until the stories are ready: cards are plain
        <article> elements. `slug` stays in the JSON for reactivation, but the
        slugs must be reviewed first (e.g. Gabriella/Turin currently has slug
        water-smart-agriculture-extremadura). Re-enable with
        <NuxtLinkLocale :to="`/stories/${card.slug}`">.
      -->
      <article
        v-for="(card, index) in cards"
        :key="card.slug"
        data-testid="story-card"
        class="relative flex min-h-140 flex-col gap-3 overflow-hidden px-8 pt-11"
        :style="{ backgroundImage: cardStyles[index]?.gradient }"
      >
        <h2
          class="relative font-adapt-heavy text-4xl leading-tight"
          :class="cardStyles[index]?.nameClass"
        >
          {{ card.name }}
        </h2>
        <p
          class="relative font-adapt-keyword text-2xl uppercase leading-tight tracking-wide text-adapt-paper"
        >
          {{ card.line }}
        </p>
        <p
          data-testid="coming-soon"
          class="relative mt-auto mb-11 self-start rounded-full border border-adapt-paper/60 px-4 py-1 font-adapt-keyword text-lg uppercase tracking-widest text-adapt-paper"
        >
          {{ comingSoon }}
        </p>
      </article>
    </section>
  </div>
</template>

<style scoped>

</style>