import { readFileSync } from "node:fs"
import path from "node:path"
import { describe, expect, it } from "vitest"

const root = path.resolve(__dirname, "../..")
const names = ["Gabriella", "María", "Lorena", "Joana"]
const expected: Record<string, string> = {
  en: "Coming soon",
  es: "Próximamente",
  it: "Prossimamente",
}

describe("stories index coming-soon cards (#58)", () => {
  for (const locale of ["en", "es", "it"]) {
    it(`${locale}: comingSoon label and 4 named cards`, () => {
      const json = JSON.parse(
        readFileSync(path.join(root, `content/${locale}/stories-index.json`), "utf8"),
      )
      expect(json.comingSoon).toBe(expected[locale])
      expect(json.cards.map((c: { name: string }) => c.name)).toEqual(names)
      for (const c of json.cards) {
        expect(c.slug).toBeTruthy()
        expect(c.line).toBeTruthy()
      }
    })
  }

  it("component has no links or portrait images and uses the label prop", () => {
    const vue = readFileSync(path.join(root, "app/components/stories/StoriesIndexPoster.vue"), "utf8")
    const template = vue.slice(vue.indexOf("<template>")).replace(/<!--[\s\S]*?-->/g, "")
    expect(template).not.toContain("NuxtLinkLocale")
    expect(template).not.toContain("<img")
    expect(vue).not.toMatch(/historias?-\d\.png|historia-2\.png/)
    expect(template).toContain("{{ comingSoon }}")
  })
})
