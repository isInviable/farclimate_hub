## MODIFIED Requirements

### Requirement: Auto-compute tsvector via trigger

The system SHALL create a trigger function `knowledge.fulltext_fts_trigger()` that fires BEFORE INSERT OR UPDATE on `knowledge.fulltext`. The trigger SHALL compute `NEW.fts` from `NEW.fulltext` using a text search configuration determined by `NEW.lang`:
- `'en'` → `'english'`
- `'es'` → `'spanish'`
- `'it'` → `'italian'`
- any other value → `'simple'`

If `NEW.fulltext` is NULL or empty, `NEW.fts` SHALL be set to NULL.

#### Scenario: English document inserted
- **WHEN** a row is inserted into `knowledge.fulltext` with `lang = 'en'` and non-empty fulltext
- **THEN** the `fts` column SHALL be populated with `to_tsvector('english', fulltext)`

#### Scenario: Spanish document inserted
- **WHEN** a row is inserted into `knowledge.fulltext` with `lang = 'es'` and non-empty fulltext
- **THEN** the `fts` column SHALL be populated with `to_tsvector('spanish', fulltext)`

#### Scenario: Italian document inserted
- **WHEN** a row is inserted into `knowledge.fulltext` with `lang = 'it'` and non-empty fulltext
- **THEN** the `fts` column SHALL be populated with `to_tsvector('italian', fulltext)`

#### Scenario: Unknown language
- **WHEN** a row is inserted with `lang = 'fr'` (not yet mapped)
- **THEN** the `fts` column SHALL be populated with `to_tsvector('simple', fulltext)`

#### Scenario: Null fulltext
- **WHEN** a row is inserted with `fulltext = NULL`
- **THEN** the `fts` column SHALL be NULL

#### Scenario: Update triggers recomputation
- **WHEN** a row's `fulltext` is updated
- **THEN** the `fts` column SHALL be recomputed using the current `lang` value

### Requirement: Backfill existing rows

When the text search configuration of a language changes, the system SHALL provide a separate command to recompute `fts` for its existing rows. `db:create` SHALL NOT run it. For Italian, that command is `db:backfill-italian-fts`.

#### Scenario: Existing data populated
- **WHEN** an operator runs `db:backfill-italian-fts`
- **THEN** every Italian row with non-empty `fulltext` SHALL have an `fts` value computed with the `italian` configuration
