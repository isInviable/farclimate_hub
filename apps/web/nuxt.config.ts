// https://nuxt.com/docs/api/configuration/nuxt-config
// import tailwindcss from '@tailwindcss/vite'
import { existsSync } from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import { config as loadEnv } from 'dotenv'
import { DEFAULT_GENERATIVE_MODEL_NAME } from './server/utils/llmModelConfig'

// Nuxt loads `.env` from apps/web only; merge repo-root `.env` for shared secrets (e.g. service role).
const appRoot = path.dirname(fileURLToPath(import.meta.url))
const repoRootEnv = path.resolve(appRoot, '../../.env')
if (existsSync(repoRootEnv)) {
  loadEnv({ path: repoRootEnv })
}

export default defineNuxtConfig({
  modules: [
    '@nuxt/content',
    '@nuxt/eslint',
    '@nuxt/ui',
    '@nuxt/image',
    '@nuxt/scripts',
    '@nuxt/test-utils',
    '@nuxtjs/google-fonts',
    '@nuxtjs/i18n',
    '@vueuse/nuxt',
    '@pinia/nuxt'
  ],
  components: [
    {
      path: '~/components/explorer',
      pathPrefix: false
    },
    {
      path: '~/components/connected',
      pathPrefix: false
    },
    {
      path: '~/components/mission',
      pathPrefix: false
    },
    {
      path: '~/components/global',
      pathPrefix: false
    },
    {
      path: '~/components/home',
      pathPrefix: false
    },
    {
      path: '~/components/how-to',
      pathPrefix: false
    },
    {
      path: '~/components/about',
      pathPrefix: false
    },
    {
      path: '~/components/skills',
      pathPrefix: false
    },
    {
      path: '~/components/stories',
      pathPrefix: false
    },
    {
      path: '~/components/site',
      pathPrefix: false
    }
  ],
  devtools: {
    enabled: true
  },
  css: ['~/assets/css/main.css'],
  runtimeConfig: {
    supabaseServiceRoleKey: process.env.SUPABASE_SERVICE_ROLE_KEY || '',
    podcastArtifactBucket: process.env.NUXT_PODCAST_ARTIFACT_BUCKET || 'human-artifacts',
    generativeModel: process.env.NUXT_GENERATIVE_MODEL || DEFAULT_GENERATIVE_MODEL_NAME,
    podcastSummarizeModel: process.env.NUXT_PODCAST_SUMMARIZE_MODEL || DEFAULT_GENERATIVE_MODEL_NAME,
    slideshow_model_name: process.env.NUXT_SLIDESHOW_MODEL_NAME || DEFAULT_GENERATIVE_MODEL_NAME,
    googleTtsApiKey: process.env.GOOGLE_TTS_API_KEY || process.env.NUXT_GOOGLE_TTS_API_KEY || '',
    podcastTtsLanguageCode: process.env.NUXT_PODCAST_TTS_LANGUAGE_CODE || 'en-US',
    podcastTtsVoiceName: process.env.NUXT_PODCAST_TTS_VOICE_NAME || '',
    podcastTtsSsmlGender: process.env.NUXT_PODCAST_TTS_SSML_GENDER || 'NEUTRAL',
    public: {
      supabaseUrl: process.env.SUPABASE_URL,
      supabasePublishableKey: process.env.SUPABASE_PUBLISHABLE_KEY,
      mapbox: {
        accessToken: process.env.NUXT_PUBLIC_MAPBOX_API_KEY || ''
      }
    }
  },
  routeRules: {
    '/': { prerender: true },
    '/es': { prerender: true },
    '/it': { prerender: true },
    '/how-to': { prerender: true },
    '/es/how-to': { prerender: true },
    '/it/how-to': { prerender: true },
    '/about': { prerender: true },
    '/es/about': { prerender: true },
    '/it/about': { prerender: true },
    // i18n strategy is prefix_except_default: unprefixed rules do not
    // apply to /es/* or /it/*, so those locale paths would still SSR.
    '/connected/**': { ssr: false },
    '/es/connected/**': { ssr: false },
    '/it/connected/**': { ssr: false },
    '/explorer/**': { ssr: false },
    '/es/explorer/**': { ssr: false },
    '/it/explorer/**': { ssr: false },
    // Auth session lives in localStorage, so SSR always sees a logged-out user.
    '/admin/**': { ssr: false },
    '/es/admin/**': { ssr: false },
    '/it/admin/**': { ssr: false }
  },
  compatibilityDate: '2025-01-15',
  vite: {
    // plugins: [tailwindcss()],
    resolve: {
      alias: {
        'venn.js': path.resolve(__dirname, './node_modules/venn.js/build/venn.js')
      }
    }
  },
  eslint: {
    config: {
      stylistic: false
      // {
      // commaDangle: 'never',
      // braceStyle: '1tbs'

      // }
    }
  },
   ui: {
    colorMode: false,
    
  },
  i18n: {
    defaultLocale: 'en',
    locales: [
      { code: 'en', name: 'English', files: ['en.json', 'connected/en.json'] },
      { code: 'es', name: 'Español', files: ['es.json', 'connected/es.json'] },
      { code: 'it', name: 'Italiano', files: ['it.json', 'connected/it.json'] }
    ],
    langDir: 'locales/',
    strategy: 'prefix_except_default',
    detectBrowserLanguage: {
      useCookie: true,
      cookieKey: 'i18n_redirected',
      redirectOn: 'root'
    }
  },
  // Matches `--font-sans`, `--font-mono`, `--font-display` in app/assets/css/main.css
  // https://google-fonts.nuxtjs.org/getting-started/setup
  googleFonts: {
    display: 'swap',
    subsets: ['latin', 'latin-ext'],
    families: {
      Inter: [400, 500, 600, 700],
      'Martian Mono': [300, 400, 500, 600, 700],
      Outfit: [400, 500, 600, 700, 800, 900],
      'Julius Sans One': [400],
      'Archivo Black': [400],
      'Bebas Neue': [400],
      Actor: [400]
    }
  }
})
