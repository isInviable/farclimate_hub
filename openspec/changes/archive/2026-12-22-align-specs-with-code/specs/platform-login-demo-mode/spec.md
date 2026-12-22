## MODIFIED Requirements

### Requirement: The UI communicates whether the user is in demo mode or authenticated mode

The platform SHALL expose a consistent user-facing distinction between demo mode and authenticated mode so users can understand why public browsing is available without login and why persistence-related actions require authentication. This distinction SHALL be presented in the explorer (browser) header (the header used within the explorer/Solutions flow), not in the main site-wide header. Pin and private pinboard affordances SHALL remain visible to demo users; auth messaging SHALL appear at interaction time via the auth-required modal rather than by hiding controls.

#### Scenario: Demo user encounters a login-gated pin action

- **WHEN** a demo user clicks a pin capture control
- **THEN** the platform SHALL explain via modal that login is required to save to a personal pinboard
- **AND** the platform SHALL offer Log in / Register and Cancel actions

#### Scenario: Demo user encounters private pinboard navigation from header

- **WHEN** a demo user clicks the private pinboard control in the explorer header
- **THEN** the platform SHALL explain via modal that login is required to view and manage their pinboard
- **AND** the platform SHALL NOT navigate to `/explorer/board` until the user authenticates, and dismissing the modal SHALL leave the user on the current page

#### Scenario: Authenticated user views the explorer header

- **WHEN** an authenticated user is using the explorer (Solutions flow)
- **THEN** the explorer header SHALL present signed-in state affordances (e.g. user email and Log out) consistent with an authenticated session rather than demo-mode messaging

#### Scenario: Demo user views the explorer header

- **WHEN** a demo user is using the explorer (Solutions flow)
- **THEN** the explorer header SHALL show demo mode indication and a Sign in control so the user can authenticate from within the explorer

### Requirement: Auth prompt API is available for persistence gates

The platform SHALL expose a reusable client-side auth prompt API (e.g. `promptAuthForPersistence(context)`) that returns `true` when the user is authenticated and `false` when a demo user is shown the auth-required modal. The API SHALL support at least `pin` and `board` contexts with distinct localized title and body copy. The modal SHALL be mountable once in the explorer layout and invokable from any descendant component without duplicating modal markup.

#### Scenario: Authenticated caller receives immediate success

- **WHEN** an authenticated user triggers `promptAuthForPersistence` for any context
- **THEN** the function SHALL return `true` without opening a modal

#### Scenario: Demo caller opens modal and returns false

- **WHEN** a demo user triggers `promptAuthForPersistence('pin')`
- **THEN** the auth-required modal SHALL open with pin-context copy
- **AND** the function SHALL return `false` until the user authenticates, and the original action SHALL NOT run automatically after login

#### Scenario: Modal cancel dismisses without navigation

- **WHEN** a demo user clicks Cancel on the auth-required modal
- **THEN** the modal SHALL close
- **AND** the user SHALL remain on the current page with no login redirect
