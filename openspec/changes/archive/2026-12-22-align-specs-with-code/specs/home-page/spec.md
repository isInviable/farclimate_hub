## MODIFIED Requirements

### Requirement: Inspiration carousel
The carousel SHALL show one full-bleed photograph at a time, with a title and a card that holds a kicker, a body, and a stone image. Each card SHALL link to the recipe it describes, in the current locale. Dots and arrows SHALL move between slides, and the slides SHALL also advance on their own.

#### Scenario: Three slides
- **WHEN** the Spanish home renders the carousel
- **THEN** the slides are, in order, the amphibious houses of Maasbommel with a blue card, the SAFE agroforestry project with a yellow card, and Bosco Limite in Carmignano di Brenta with an aqua card

#### Scenario: Change slide
- **WHEN** the user activates a dot or an arrow
- **THEN** the carousel shows the corresponding slide

#### Scenario: Open a recipe
- **WHEN** the user activates the Maasbommel card on the Spanish home
- **THEN** that case study opens in Spanish

### Requirement: Responsive layout
Below 1024px the hero SHALL stack wordmark, sea-glass image, intro, and call to action in a single column, the stats block SHALL span the content width, the recipe diagram SHALL stack its groups, stone pile, and solutions link in one column, the carousel SHALL show one full-bleed slide with dots and arrows, and the stories heading and link SHALL sit over the photograph.

#### Scenario: Phone layout
- **WHEN** the home is opened on a 390px-wide viewport
- **THEN** no horizontal scrolling occurs, every hero element is visible in one column, and the recipe solutions link is visible below the stone pile
