# about-page Specification

## Purpose

Presents the public about page in the ADAPTARIUM layout, with the reference copy in Spanish and translations in English and Italian.

## Requirements

### Requirement: About route
The site SHALL serve the about page at `/about`, `/es/about`, and `/it/about`, with the same top bar, overlay navigation, and footer as the how-to page, and without the previous site header.

#### Scenario: Reach from the menu
- **WHEN** the user selects "Quiénes somos" in the overlay
- **THEN** `/es/about` opens with the public-site top bar and the site footer
- **THEN** the previous site header is not shown

#### Scenario: Active section
- **WHEN** the user opens the overlay on the about page
- **THEN** the About us item is marked as active

### Requirement: About bands
The about page SHALL show three bands in order: a hero, a paper band, and a yellow band. It SHALL NOT show a call to action. It SHALL NOT show the retired editorial sections.

#### Scenario: Three bands and no call to action
- **WHEN** a user opens the about page
- **THEN** the hero, the paper band, and the yellow band appear in that order
- **THEN** the page shows no call to action

#### Scenario: Retired copy is gone
- **WHEN** a user opens the about page in any locale
- **THEN** the page does not show the collective-action-ladder section, the agriculture-forestry-fisheries sector grid, or the closing that calls the hub a catalyst for Europe's bioregions

### Requirement: Localized editable content
All about texts, alternative texts, and image references SHALL come from per-locale content files (en, es, it). A locale without an about file SHALL fall back to English.

#### Scenario: Edit a heading
- **WHEN** an editor changes the Spanish "what it is" heading in the Spanish content file and the site is rebuilt
- **THEN** the Spanish page shows the new heading and no component code changes are needed

#### Scenario: Missing locale
- **WHEN** the Italian about content file is missing
- **THEN** the Italian about page renders the English content

#### Scenario: Images have alternative text
- **WHEN** the about page renders in any locale
- **THEN** the hero photograph, the small sea-glass cluster, and the metaphor photograph each expose a localized alternative text

### Requirement: Narrow about layout
Below 1024px the hero title SHALL sit above its photograph, the three answers SHALL stack in order, the audience text SHALL sit above its photograph, and the metaphor photograph SHALL sit above the stepped text.

#### Scenario: Phone stack
- **WHEN** the page is viewed at 390px wide
- **THEN** the title, the hero photograph, the three answers, the audience text, the small sea-glass cluster, the metaphor photograph, and the yellow text appear in that order in one column

### Requirement: About prerendered
The about page SHALL be statically prerendered for every locale.

#### Scenario: Build output
- **WHEN** the site is built
- **THEN** `/about`, `/es/about`, and `/it/about` are emitted as prerendered HTML

### Requirement: Document title
The document title and description SHALL come from the content file of the active locale.

#### Scenario: Spanish document title
- **WHEN** the Spanish about page loads
- **THEN** the document title is "Sobre el proyecto"
- **THEN** the description says what the project is

### Requirement: About hero
The hero SHALL show a localized kicker, the word ADAPTARIUM in four stacked lines (ADAP, TA, RI, UM) in orange, the words TRANSFORMATION and HUB in smaller type, and the sea-glass photograph, on the foam ground. ADAPTARIUM, TRANSFORMATION and HUB SHALL stay untranslated. At 1024px or wider the title SHALL sit to the left of the photograph.

#### Scenario: Spanish hero
- **WHEN** the Spanish about page renders at 1280px wide
- **THEN** the kicker reads "SOBRE", ADAPTARIUM is stacked in orange, TRANSFORMATION and HUB follow it, and the photograph is on the right

### Requirement: Project answers
The paper band SHALL show, in order: what the project is, what it is not, what it aims to do, who it is for, and who is behind it. Each SHALL have a heading and a body from the content file of the active locale. At 1024px or wider the first three SHALL sit in one row, and the audience text SHALL sit to the left of the small sea-glass photograph.

#### Scenario: Five sections
- **WHEN** the about page renders in any locale
- **THEN** the paper band shows the five sections in that order, in that locale

### Requirement: Sea-glass metaphor
The yellow band SHALL show the metaphor photograph and a stepped heading, followed by a paragraph. The first heading line SHALL be orange, the second blue, and the sea-glass name SHALL take two lines in the title font. Each step SHALL sit further right than the one above it. At 1024px or wider the photograph SHALL sit to the left of the text.

#### Scenario: Stepped heading
- **WHEN** the Spanish about page renders at 1280px wide
- **THEN** "UNA SOLUCIÓN" is orange, "UNA RECETA" is blue and further right, and "VIDRIOS" and "MARINOS" follow on two lines, further right again
