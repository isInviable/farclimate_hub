import { readFileSync } from 'node:fs'
import { resolve } from 'node:path'
import { describe, expect, it } from 'vitest'
import { siteNavItems } from '~/constants/siteNav'

function readJson(path: string) {
  return JSON.parse(readFileSync(resolve(process.cwd(), path), 'utf8'))
}

describe('footer main menu', () => {
  it.each(['en', 'es', 'it'])('matches the home menu in %s', (locale) => {
    const { siteNav } = readJson(`i18n/locales/${locale}.json`)
    const { mainMenu } = readJson(`content/${locale}/footer.json`)

    expect(mainMenu.links).toEqual(
      siteNavItems.map(item => ({
        label: siteNav[item.labelKey.replace('siteNav.', '')],
        to: item.to,
      })),
    )
  })
})
