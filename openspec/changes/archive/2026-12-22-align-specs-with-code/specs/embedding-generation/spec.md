## MODIFIED Requirements

### Requirement: Standalone embedding script

The system SHALL provide a standalone script `packages/db/src/generate-embeddings.ts` runnable via `npm run db:embed` that reads all documents from `knowledge.documents`, fetches their text from `knowledge.summary_multilang` and `knowledge.fulltext`, computes embeddings, and upserts into `knowledge.embeddings`. This script SHALL operate independently from `push-climate-adapt.ts`.

#### Scenario: Re-embed after model change
- **WHEN** the user changes `GEMINI_EMBEDDING_MODEL` to a new model and runs `db:embed`
- **THEN** all embeddings SHALL be recomputed with the new model and the `model` column updated

#### Scenario: Re-embed with different dimensions
- **WHEN** the vector size needs to change from 768
- **THEN** the `vector(768)` columns and function parameters in the SQL files, and the size used by the web search, SHALL be changed before running `db:embed`, because the script does not alter the schema
