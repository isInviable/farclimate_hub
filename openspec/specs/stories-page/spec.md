# stories-page Specification

## Purpose

Defines the public stories index and each story article: a sea-glass poster with four story cards, and one shared Alfonso article used as placeholder copy.

## Requirements

### Requirement: Stories index route
The site SHALL serve the stories index at `/stories`, `/es/stories`, and `/it/stories`. The index SHALL show the public-site top bar above the poster: the wordmark, the language switcher, the session control, and the hamburger.

#### Scenario: Open the index
- **WHEN** a visitor opens `/stories`
- **THEN** the poster is shown and the previous card list is not

#### Scenario: Index top bar
- **WHEN** a visitor opens `/es/stories`
- **THEN** the top bar is above the poster and shows the wordmark, the language switcher, the session control, and the hamburger

### Requirement: Index hero
The index hero SHALL show the sea-glass photograph, a stacked wordmark, a subtitle, and three paragraphs, all from the content file of the active locale.

#### Scenario: Hero copy
- **WHEN** the index renders in Spanish and then in English
- **THEN** the wordmark reads HIS, TO, RIAS in Spanish and STO, RI, ES in English, and the subtitle and paragraphs are in each language

### Requirement: Narrow index
Below 1024px the hero copy SHALL sit in one column over the photograph, and the four cards SHALL stack in the same order.

#### Scenario: Phone
- **WHEN** the index is opened on a 390px-wide viewport
- **THEN** the four columns appear one under another, Gabriella first

### Requirement: Story article
Each of the four stories SHALL show the same Alfonso article. An unknown slug SHALL respond as not found, including the former kitchen-sink slug. Each story article SHALL show the same public-site top bar above the article.

#### Scenario: Shared article
- **WHEN** a visitor opens `water-smart-agriculture-extremadura` and then `agriculture-adaptation-europe`
- **THEN** both pages show the same Alfonso article and neither shows "Content coming soon."

#### Scenario: Kitchen sink unchanged
- **WHEN** a visitor opens the kitchen-sink story in any locale
- **THEN** the response is not found and no component showcase is shown

#### Scenario: Missing story
- **WHEN** a visitor opens a story slug that has no content file
- **THEN** the response is not found

#### Scenario: Article top bar
- **WHEN** a visitor opens a story article
- **THEN** the top bar is above the article and shows the wordmark, the language switcher, the session control, and the hamburger

### Requirement: Article regions
The article SHALL show, in order: a two-panel hero, an aqua identity-and-questions band, a full-bleed quote over the forest photograph, a Proyecto and Metodología band that includes an audio clip, then Ponderación and Resultados. The hero's left panel SHALL show the basket portrait with the stacked wordmark and "detrás de las recetas". The right panel SHALL show the roadside scene with the name and the harvest line.

#### Scenario: Hero panels
- **WHEN** a story article renders
- **THEN** the right panel shows "Alfonso" and "La cosecha que cada invierno cambia con el mundo."

#### Scenario: Later bands
- **WHEN** the visitor reads past the hero
- **THEN** the page shows "Combatir y construir", "ALFONSO SARMIENTO", "Director de extinción", "Galicia", "¿adaptación o transformación?", "METODOLOGÍA", "PONDERACIÓN", and "RESULTADOS"

### Requirement: Placeholder copy
The article strings SHALL be the template's Spanish text, including its placeholder paragraphs, and SHALL be identical in en, es, and it and on every one of the four stories.

#### Scenario: Same sentence in English
- **WHEN** the article renders on the English site
- **THEN** the first answer begins "Lorem ipsum dolor sit amet, consectetuer adipiscing elit." and a pull quote contains "Quisque rutrum."

### Requirement: Audio clip
The Metodología band SHALL include a playable audio clip titled "diagnosticar los problemas y sus causas", served from the site and not from the template host.

#### Scenario: Play
- **WHEN** the visitor starts the clip
- **THEN** audio plays from a file hosted with the site

### Requirement: Coming soon cards
The index SHALL list four stories in content order, as equal columns. Each card SHALL show the person's first name, one line, and a localized "coming soon" label over a dark gradient. The cards SHALL NOT show a portrait or link to a story. Name colors SHALL follow the card's position: orange, sea, yellow, orange.

#### Scenario: Four cards
- **WHEN** the index renders in Spanish
- **THEN** the cards are Gabriella, María, Lorena, and Joana, and each shows "Próximamente"

#### Scenario: Cards are not links
- **WHEN** the visitor activates a card
- **THEN** the page does not change
