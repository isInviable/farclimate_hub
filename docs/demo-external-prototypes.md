# Demo prototype link

Skills in the public nav temporarily opens an external prototype. This is for a demo. The in-app pages are still in the repo.

| Nav item | Temporary target |
| --- | --- |
| Skills (`training`) | https://adaptarium-skills.pages.dev/skills/ |

Connected Action (`network`) used to point at a prototype too. It was integrated in December 2026 and the nav points at `/connected` again.

The URL lives in `apps/web/app/constants/siteNav.ts` as `demoSkillsUrl`. These consumers read it:

- The home index rail (`SiteNavVertical`) and the header menu (`SiteNavOverlay`), through `siteNavItems`.
- `SiteHeader.vue`, which is only mounted by the unused `default` layout.

`/skills` and its child routes are unchanged. Typing that path still opens the in-app pages. The footer links in `content/{en,es,it}/footer.json` still point at `/skills`.

`NuxtLinkLocale` already treats an `https://` target as an external link, so no component was changed to make this work.

## Revert

After the prototype is integrated into this app:

1. In `apps/web/app/constants/siteNav.ts`, set `demoSkillsUrl` back to `/skills`. `siteNavItems` and `SiteHeader.vue` both import that constant, so this one edit restores every nav link. You can then delete the constant and inline the path if you prefer.
2. In `apps/web/tests/utils/siteNav.test.ts`, set the `training` expectation back to `/skills`.
3. Delete this file and remove the "Skills nav points at a demo prototype" subsection from `docs/README.md`.
