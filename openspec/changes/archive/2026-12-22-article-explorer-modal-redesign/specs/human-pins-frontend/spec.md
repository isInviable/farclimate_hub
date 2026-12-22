## MODIFIED Requirements

### Requirement: Pinboard provides an in-page article side panel

The pinboard (`PinBoardView` or successor, as used on both `/explorer/board` and `/explorer/board/public/[id]`) SHALL provide an in-page article reader, shown as the modal defined in `explorer-article-modal-layout` and powered by the existing `ArticleSidePanel` component. Opening the panel SHALL NOT navigate away from the pinboard; closing the panel SHALL leave the pinboard state unchanged (same view, same selected kind, same map/grid choice).

#### Scenario: Opening preserves pinboard state

- **WHEN** the user opens the article drawer on the pinboard with any view selected (grid or map)
- **THEN** the drawer SHALL appear as a modal over the pinboard without navigating away from it, and the pinboard view/section selection SHALL be preserved while the drawer is open

#### Scenario: Drawer is available on the public shared board

- **WHEN** an unauthenticated viewer opens the article drawer on a public shared pinboard
- **THEN** the drawer SHALL render the article in read-only mode without requiring authentication
