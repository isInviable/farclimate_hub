## MODIFIED Requirements

### Requirement: Nuxt UI layout

Each visible recipe section SHALL be a distinct block with a numbered heading and a markdown body, inside the continuous scroll defined in `explorer-article-modal-navigation`. Loading, error and empty states SHALL use Nuxt UI components.

#### Scenario: Default structured layout

- **WHEN** the recipe is displayed on desktop
- **THEN** each visible section appears as a separate block with a numbered heading and its markdown body
