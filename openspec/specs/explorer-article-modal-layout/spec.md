# explorer-article-modal-layout Specification

## Purpose
Defines the window in which the explorer and the pinboard show a case study, and what that view shares with the full-page article. Navigation inside the article is defined in `explorer-article-modal-navigation`.

## Requirements

### Requirement: Article opens in a blocking modal

The explorer and the pinboard SHALL open a case study in a near-fullscreen modal over a dimmed background. The modal SHALL keep keyboard focus inside it and scroll its own content. The page behind it SHALL NOT scroll or respond until the modal is closed.

#### Scenario: Close the modal

- **WHEN** the user presses Escape or activates the close control
- **THEN** the modal closes and the page behind it responds again

#### Scenario: Long content

- **WHEN** the article is taller than the modal
- **THEN** the content scrolls inside the modal and the page behind it does not move

### Requirement: Modal controls

The top-right corner of the modal SHALL show controls to open the full-page article in a new tab, to pin the document, and to close the modal. The first two SHALL appear only once the document has loaded.

#### Scenario: Open the full page

- **WHEN** the user activates the full-page control
- **THEN** `/articles/<id>` opens in a new tab in the current locale

### Requirement: Move between cases

When the modal opens from a list of at least two cases, its footer SHALL show the titles of the previous and next case and controls to open them. Alt with the left or right arrow key SHALL do the same. At either end of the list, the control with no target SHALL be disabled.

#### Scenario: Next case

- **WHEN** the user presses Alt and the right arrow key and a next case exists
- **THEN** the modal shows the next case without closing

#### Scenario: First case

- **WHEN** the first case in the list is open
- **THEN** the previous control is disabled

### Requirement: One article view for modal and page

The modal and the full-page article route SHALL use the same article view, with the same tabs and recipe content. The full page SHALL NOT use the modal shell. Neither SHALL offer a tab for the full original text; the original is reached through the link defined in `explorer-article-source-link`.

#### Scenario: Full-page article

- **WHEN** the user opens `/articles/<id>`
- **THEN** the article shows the same tabs and recipe segments as in the modal, without a modal

### Requirement: Summary content

The summary segment SHALL show the short description, the sector, hazard, solution-type and keyword tags, a detail column, and the image gallery as one horizontal strip. The date, geographic area and bioregion SHALL appear in the detail column only when they have a value.

#### Scenario: Missing details

- **WHEN** a document has no date, geographic area or bioregion
- **THEN** those entries are omitted and the rest of the summary is shown

#### Scenario: No images

- **WHEN** a document has no gallery images
- **THEN** the gallery shows a placeholder and a short message

### Requirement: Map without a location

The map segment SHALL remain in the recipe when the document has no valid coordinates, and SHALL show an empty state in place of the map.

#### Scenario: No coordinates

- **WHEN** a document has no valid coordinates
- **THEN** the map segment shows an empty state and no error

### Requirement: Content can be pinned from the article view

Gallery images, contacts, websites, references, recipe sections, chat answers and selected text SHALL offer pin capture in both the modal and the full page, and each pin SHALL keep the identity of its document.

#### Scenario: Pin a recipe section

- **WHEN** an authenticated user pins a recipe section and saves
- **THEN** a `recipe_section` pin is created with the document's `source_document_uid`
