# explorer-article-modal-navigation Specification

## Purpose
Defines how a reader moves around a case study in the article view: the primary tabs, and the layout of the recipe, chat and contacts panels. The recipe sidebar is defined in `explorer-recipe-chapter-nav`.

## Requirements

### Requirement: Primary article tabs

The article view SHALL present the primary tabs Recipe, Chat, and Contact and references, in that order, and SHALL open on Recipe. A further tab for pins MAY follow them, as defined in `article-pins-tab`. Summary SHALL NOT be a primary tab. Tab labels SHALL come from the i18n files.

#### Scenario: Article without pins

- **WHEN** the article view loads a document that has no pins
- **THEN** it shows exactly Recipe, Chat, and Contact and references, with Recipe active

#### Scenario: Switch panel

- **WHEN** the user activates Chat
- **THEN** only the chat panel is visible

### Requirement: Recipe content is a single vertical scroll

The summary, the map and every visible recipe section SHALL be shown in one continuous vertical scroll, in the order defined by `explorer-recipe-chapter-nav`. The article view SHALL NOT page through them as slides.

#### Scenario: Read without paging

- **WHEN** the user scrolls the recipe
- **THEN** they move from the summary to the map and through each section without activating a next or previous control

### Requirement: Recipe sidebar layout

At 1024px or wider, the recipe SHALL show the chapter sidebar to the left of the content, and the sidebar SHALL stay visible while the content scrolls. Below 1024px the sidebar SHALL be hidden and the content SHALL use the full width.

#### Scenario: Wide viewport

- **WHEN** the user scrolls the recipe at 1400px wide
- **THEN** the chapter sidebar stays visible beside the content

#### Scenario: Narrow viewport

- **WHEN** the recipe is viewed at 390px wide
- **THEN** the chapter sidebar is not shown

### Requirement: Chat and contacts have no submenu

Chat, and Contact and references, SHALL each be a single panel without a sidebar menu. The contacts panel SHALL show contact persons, websites and references. A missing group SHALL show its own empty message, and a document with none of them SHALL show one empty state.

#### Scenario: Open contacts

- **WHEN** the user activates Contact and references
- **THEN** the contacts, websites and references appear in one panel

#### Scenario: No contact information

- **WHEN** the document has no contacts, websites or references
- **THEN** the panel shows one empty state and no error

### Requirement: Tabs expose their state to assistive technology

The primary tabs SHALL use tab semantics that identify the active tab and the panel each tab controls.

#### Scenario: Active tab is announced

- **WHEN** Recipe is active
- **THEN** its tab is marked as selected and refers to the recipe panel
