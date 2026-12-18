import { readFileSync } from "node:fs"
import path from "node:path"
import { describe, expect, it } from "vitest"

const LOCALES = ["en", "es", "it"] as const
const webRoot = path.resolve(__dirname, "../..")

interface Slide {
  title: string
  card: { body: string; to: string }
}

function slides(locale: string): Slide[] {
  const file = path.join(webRoot, "content", locale, "home.json")
  return JSON.parse(readFileSync(file, "utf8")).inspire.slides
}

describe("home inspire carousel (#51)", () => {
  it("has the new English copy", () => {
    const s = slides("en")
    expect(s).toHaveLength(3)
    expect(s[0]!.title).toBe("A neighbourhood that rises with the river when it floods.")
    expect(s[0]!.card.body).toBe("by the amphibious houses of Maasbommel, the Netherlands, completed in 2005 and led by developer Dura Vermeer and Factor Architecten.")
    expect(s[1]!.title).toBe("Farmland that combines walnut trees and wheat to move away from monoculture.")
    expect(s[1]!.card.body).toBe("by the SAFE project (Silvoarable Agroforestry for Europe), carried out with INRA in Montpellier, France.")
    expect(s[2]!.title).toBe("A forest that recharges the aquifer to cope with water scarcity.")
    expect(s[2]!.card.body).toBe("by Bosco Limite in Carmignano di Brenta, Italy, created between 2011 and 2013 and managed by the Brenta Land Reclamation Board, Veneto Agricoltura and local authorities.")
  })

  it.each(LOCALES)("every slide in %s links to a recipe", (locale) => {
    const s = slides(locale)
    expect(s).toHaveLength(3)
    for (const slide of s) {
      expect(slide.card.to).toMatch(/^\/articles\/[0-9a-f-]{36}$/)
    }
  })

  it("uses the same links across locales", () => {
    const links = LOCALES.map((l) => slides(l).map((x) => x.card.to))
    expect(links[0]).toEqual([
      "/articles/7fc41393-6334-4069-89cc-9d1678f9c81e",
      "/articles/63b79f9f-ef84-4d4c-9052-d61c65d9d1d3",
      "/articles/88b133d9-2169-4c82-bd14-240155ccd254",
    ])
    expect(links[1]).toEqual(links[0])
    expect(links[2]).toEqual(links[0])
  })
})
