# Proposal

## Why

Several main specs describe earlier versions of the database setup and the public pages. The eTranslation work depends on the database specs, so they must match the code before it starts.

## What Changes

- Correct the database specs: Italian text search, the Italian backfill, the list of SQL files, array indexes, and the fixed embedding size.
- Update the about, home and stories specs to the pages published in December 2026. Page texts are no longer copied into the specs, because they live in the content files and change often.
- Clarify what happens when a visitor dismisses the login prompt, and remove a duplicated project requirement.

No code changes.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `keyword-search`, `consolidated-knowledge-schema`, `array-field-gin-indexes`, `embedding-generation`: match the SQL and scripts.
- `about-page`, `home-page`, `stories-page`: match the published pages.
- `platform-login-demo-mode`, `human-projects`: clarification and duplicate removal.

## Impact

Only files under `openspec/`.
