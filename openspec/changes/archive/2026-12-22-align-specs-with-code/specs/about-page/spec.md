## REMOVED Requirements

### Requirement: Hero
**Reason**: The hero now shows the ADAPTARIUM wordmark.
**Migration**: Replaced by "About hero".

### Requirement: Paper band
**Reason**: The band gained a section, and its texts changed.
**Migration**: Replaced by "Project answers".

### Requirement: Yellow band
**Reason**: It copied texts that belong to the content files.
**Migration**: Replaced by "Sea-glass metaphor".

## ADDED Requirements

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

## MODIFIED Requirements

### Requirement: Document title
The document title and description SHALL come from the content file of the active locale.

#### Scenario: Spanish document title
- **WHEN** the Spanish about page loads
- **THEN** the document title is "Sobre el proyecto"
- **THEN** the description says what the project is
