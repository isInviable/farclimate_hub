## REMOVED Requirements

### Requirement: Old migration files are removed

**Reason**: It described a one-time cleanup that is complete, and its file count is out of date.
**Migration**: None. The current files are listed in "Consolidated SQL migration files produce identical schema".

## MODIFIED Requirements

### Requirement: Consolidated SQL migration files produce identical schema

The `packages/db/sql/` directory SHALL contain 6 numbered setup files that, when executed in order, produce a `knowledge` schema with the tables, indexes, and functions described by the remaining requirements in this spec. The files SHALL be:

1. `01_schema_and_extensions.sql` — schema creation and pgvector extension
2. `02_tables.sql` — all tables with final column definitions and all indexes
3. `03_triggers.sql` — trigger functions and triggers
4. `04_search_functions.sql` — all knowledge-schema search functions
5. `05_facet_functions.sql` — all knowledge-schema facet functions
6. `06_public_api.sql` — public wrapper functions and GRANT statements

The directory MAY also contain maintenance files that `db:create` does not run: `07_backfill_italian_fts.sql`, `drop_knowledge.sql` and `truncate_knowledge.sql`.

#### Scenario: Fresh database setup produces correct tables
- **WHEN** `db:create` runs the 6 consolidated SQL files on a fresh database with no `knowledge` schema
- **THEN** the resulting schema SHALL contain exactly the tables `knowledge.documents`, `knowledge.summary`, `knowledge.summary_multilang`, `knowledge.fulltext`, `knowledge.embeddings`, `knowledge.recipe`, and `knowledge.document_images`, and `knowledge.documents` SHALL NOT have an `image_url` column

#### Scenario: Fresh database setup produces correct indexes
- **WHEN** `db:create` completes on a fresh database
- **THEN** the schema SHALL have: GIN indexes on `summary.sectors`, `summary.climate_impacts`, `summary.adaptation_approaches`, `summary.keywords`; a GIN index on `fulltext.fts`; an ivfflat index on `embeddings.embedding`; a unique constraint on `(document_id, lang)` for `knowledge.recipe`; a unique constraint on `(document_id, position)` for `knowledge.document_images`; and a composite index on `knowledge.document_images (document_id, position)`

#### Scenario: Fresh database setup produces correct functions
- **WHEN** `db:create` completes on a fresh database
- **THEN** the schema SHALL have functions: `knowledge.match_documents`, `knowledge.keyword_search`, `knowledge.hybrid_search`, `knowledge.get_filter_facets`, `knowledge.get_summary_facet_arrays`, `knowledge.ts_config_for_lang`, and `knowledge.fulltext_fts_trigger`; plus public wrappers: `public.hybrid_search`, `public.keyword_search`, `public.get_all_documents`, `public.get_documents_by_ids`, `public.get_document_by_uid`, `public.get_filter_facets`, `public.get_summary_facet_arrays`

#### Scenario: GRANT statements are preserved
- **WHEN** `db:create` completes
- **THEN** the `anon` and `authenticated` roles SHALL have USAGE on `knowledge` schema and SELECT on all tables (including `knowledge.document_images`), with default privileges set for future tables

### Requirement: create-tables.ts references consolidated files

The `packages/db/src/create-tables.ts` file SHALL list the 6 setup files in order.

#### Scenario: create-tables.ts runs successfully
- **WHEN** `npm run db:create` (or equivalent) is executed
- **THEN** it SHALL execute the 6 files in order (01 through 06) without errors

#### Scenario: Idempotent execution
- **WHEN** `db:create` is run twice consecutively
- **THEN** the second run SHALL succeed without errors (all statements use IF NOT EXISTS / CREATE OR REPLACE)

### Requirement: No backfill UPDATE on fresh schema

The 6 setup files SHALL NOT contain any `UPDATE` statements intended to backfill existing data (such as `UPDATE knowledge.fulltext SET fulltext = fulltext`). The fts trigger SHALL fire naturally during data ingestion.

#### Scenario: Trigger populates fts on insert
- **WHEN** a row is inserted into `knowledge.fulltext` with a non-empty `fulltext` value and `lang = 'en'`
- **THEN** the `fts` column SHALL be automatically populated by the trigger using the `english` tsvector configuration
