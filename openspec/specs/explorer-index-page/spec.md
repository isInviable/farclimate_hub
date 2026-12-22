# explorer-index-page Specification

## Purpose
Defines the explorer landing page: its look, its translations, and its links into the explorer.

## Requirements

### Requirement: Explorer landing page matches editorial shell

The explorer index route SHALL use the same neutral / warm-neutral design tokens and layout vocabulary as the main explorer page (`bg-neutral-lightest`, bordered editorial surfaces, Nuxt UI controls). New markup SHALL NOT introduce ad hoc hex colors or arbitrary Tailwind spacing values when an equivalent theme utility exists.

#### Scenario: Landing renders without gray-* legacy utilities

- **WHEN** the explorer index page loads
- **THEN** primary backgrounds and text colors SHALL resolve through project neutral tokens (e.g. `neutral-*` / configured warm-neutral scales), not legacy `gray-*` palette classes used only on this page before the change

### Requirement: Landing content is internationalized

All user-visible strings on the explorer index page (headings, body copy, buttons, search placeholder, helper text, and page meta titles/descriptions exposed to Nuxt) SHALL be defined in the i18n locale files and referenced via `useI18n` / `$t`.

#### Scenario: Non-default locale

- **WHEN** the active UI locale is not English
- **THEN** the explorer index page SHALL display translated strings for every control and paragraph that was hard-coded English prior to this change

### Requirement: Sector links search with a localized term

Each sector card on the landing page SHALL link to the main explorer with a `sector` value that is the sector's name in the active locale. The "view all" controls SHALL link with `sector=all`.

#### Scenario: Spanish sector card

- **WHEN** the user opens the landing page in Spanish and activates the forestry card
- **THEN** the explorer opens with `sector=Silvicultura` and searches for that text
