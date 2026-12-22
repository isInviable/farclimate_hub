## MODIFIED Requirements

### Requirement: Upsert embeddings into the database during push

The `push-climate-adapt.ts` script SHALL compute one embedding for each English augmented document and one for each translation file, and upsert them into `knowledge.embeddings` with the language of the text as `lang` and `content_type='composed'`. The upsert SHALL use `ON CONFLICT (document_id, lang, content_type) DO UPDATE` to be idempotent. Translated embeddings are specified in `knowledge-embeddings-multilang`.

#### Scenario: First push with embeddings
- **WHEN** `db:push` runs for the first time with the embeddings table present
- **THEN** each document SHALL have one row in `knowledge.embeddings` for English and one for each language with translated text, each with its computed vector

#### Scenario: Re-push after content change
- **WHEN** `db:push` runs again and the text used for a document's embedding has changed in one language
- **THEN** the embedding for that language SHALL be recomputed (cache miss due to content change) and the row updated
