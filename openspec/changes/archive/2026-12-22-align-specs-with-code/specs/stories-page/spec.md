## REMOVED Requirements

### Requirement: Four portrait columns
**Reason**: The columns no longer show portraits or open a story while the stories are being prepared.
**Migration**: Replaced by "Coming soon cards".

### Requirement: Portrait cycle
**Reason**: The index no longer shows portraits.
**Migration**: Replaced by "Coming soon cards".

## ADDED Requirements

### Requirement: Coming soon cards
The index SHALL list four stories in content order, as equal columns. Each card SHALL show the person's first name, one line, and a localized "coming soon" label over a dark gradient. The cards SHALL NOT show a portrait or link to a story. Name colors SHALL follow the card's position: orange, sea, yellow, orange.

#### Scenario: Four cards
- **WHEN** the index renders in Spanish
- **THEN** the cards are Gabriella, María, Lorena, and Joana, and each shows "Próximamente"

#### Scenario: Cards are not links
- **WHEN** the visitor activates a card
- **THEN** the page does not change

## MODIFIED Requirements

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
