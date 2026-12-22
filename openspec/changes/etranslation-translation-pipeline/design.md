# Design

## Context

See `proposal.md` for motivation. Three tests in `experiments/etranslation_test/` (results in `RESULTADOS.md`) established the constraints:

- **eTranslation is asynchronous.** `POST /askTranslate` returns a request id, and the result is posted later to a public HTTPS address. We found no way to poll for results.
- **HTML documents work; Markdown text does not.** Sent as text, 42 % of fields had structural differences. Sent as HTML, 1–3 % did, nearly all of them in bold text.
- **The quota behaves like a queue limit.** In the last test, error `-11200` first appeared at the 51st open document, which matches the documented limit of 50. This is inferred from one run.
- **Delivery time varies by language and by day.** Median times ranged from 1 to 28 minutes, and the slowest delivery in the last test took 34. In an earlier test, two Czech documents had not arrived after 20 minutes, when we stopped waiting.
- **Throughput:** 100 documents in 41 minutes, which puts 3,066 at about 21 hours.

The corpus has 146 English articles and no raw HTML, tables, images or code blocks. 46 articles have no summary and 6 have no subtitle.

The validation rules below were tried on 102 documents from the tests: none failed a blocking rule and 35 had warnings.

Quality was only spot-checked, in Spanish and Italian. It was close to Gemini, with some errors in technical terms.

## Goals / Non-Goals

**Goals:**
- Correct behaviour if the process is killed at any instruction, without cleanup steps.
- Every decision made by hand during the tests becomes a rule that can be tested.

**Non-Goals:**
- A general abstraction for several translation providers.
- Term glossaries inside running text. Replacing words after translation breaks agreement in inflected languages, so only whole headings can be overridden.
- Automatic assessment of translation quality.

## Decisions

### 1. Separate command, with Gemini untouched

A new entry point, `pipeline/translate_etranslation.py`, backed by the package `pipeline/etranslation/`:

| Command | Purpose |
|---|---|
| `run [--langs] [--docs]` | Start or continue |
| `status [--failed]` | Progress and failures, read-only |
| `retry [--langs] [--docs]` | Return failed pairs to pending |
| `rebuild [--langs] [--docs]` | Regenerate files from raw results |

*Alternative:* an `--engine` option in `translate_augmented.py`. Rejected because that script is synchronous, requires a Gemini key on import and writes results directly.

### 2. SQLite ledger

The ledger is `pipeline/caches/etranslation.sqlite`, in WAL mode, using Python's standard library.

- `jobs`: one row per `(stem, lang)` with state, source hash, attempt count, last error and timestamps.
- `attempts`: one row per submission with its reference, request id, times and outcome. This is the failure history.

```
pending → submitting → in_flight → received → done | done_with_warnings
   ↑           └────────────┴─────────┴──→ pending (attempts left) | failed
   └── retry ← failed          source hash changed: done → pending
```

*Alternative:* JSON files, as in the prototype. Rejected because it rewrote whole files and lost its request list when it was killed.

### 3. Record first, then act

- `submitting` is committed with its reference **before** the request is sent. After a crash it is treated as in flight, so either the result arrives or the time limit applies. The worst case is one duplicate translation.
- A collected result is written to disk and committed as `received` **before** it is confirmed to the relay.
- Published files are written to a temporary file in the same directory and then renamed.
- On start, `received` jobs are processed before anything is submitted.

### 4. Results are matched by reference

`externalReference` carries `<stem>:<lang>:<hash prefix>:<attempt>`. A delivery is accepted if its hash prefix matches the current source, whichever attempt it belongs to. Everything else is confirmed and logged as ignored. This covers late, repeated and outdated results with one rule.

The source hash covers only the translated fields. Changes to conversion code do not alter it, since `rebuild` handles them.

### 5. Scheduling

- At most 45 open requests in total, leaving room below 50, and at most 10 per language. Languages are served in rotation.
- On `-11200`, submissions pause for 60 seconds while collection continues.
- Expired requests may still occupy the service's queue without us knowing, so the quota response always takes precedence over the local count.
- The relay health check must pass before each batch of submissions.

### 6. Error classes

| Class | Examples | Action |
|---|---|---|
| Wait | Quota, network, HTTP 5xx, relay down | Back off up to 5 minutes, no attempt counted |
| Stop | HTTP 401 or 403 | End the run |
| Attempt | Failure callback, expiry, invalid result | Count it and retry, up to 3 |
| Permanent | Unsupported pair, rejected request | Mark as failed at once |

An invalid result is retried only once for the same reason, because the engine is likely to return the same text again. Unknown error codes are treated as *Attempt*, so they are always bounded.

### 7. Conversion and validation

Ported from the prototype: `markdown-it-py` to HTML, one document per article with each field in `<div id>`, bare addresses in `<span translate="no">`, and `markdownify` back to Markdown.

One addition: a bold span that ends in punctuation and is followed directly by a letter does not close in Markdown (5 fields in the last test). The converter moves the punctuation outside the bold text.

Validation compares the translation with the English text **after the same round trip**, counting with a CommonMark parser. The round trip adds blank lines between paragraphs, and comparing with the original text would report false differences.

| Blocking | Warning |
|---|---|
| Missing field, heading levels, link count, altered address, full text length outside 0.5–2.0 | Bold count, list item count, visible `**` |

### 8. Heading overrides

Optional files at `pipeline/translation_overrides/<lang>.json`, tracked in git, map an English heading to its reviewed translation. They are applied by position, which is safe because validation requires the same heading sequence. They run during conversion, so `rebuild` applies them to existing translations.

### 9. Relay

It stays a single standard-library Python file, moved to `pipeline/etranslation/relay/` with its service and Apache configuration. Changes from the test version:

- `POST /ack` deletes confirmed results, replacing the client-side cursor.
- Separate secrets for delivering and collecting. The delivery secret has to be in the URL, because eTranslation only accepts an address.
- `/health` tests writing to storage.
- Deletion of results older than 14 days.
- Runs as a dedicated user. It currently runs as root.
- Apache stops logging this path. The current token is already in its access log, so it is replaced.

The VPS has 1.2 GB free (88 % used). The full run would need roughly 200 MB if nothing were deleted, so confirmed deletion leaves ample room.

*Alternative:* a hosted queue or Supabase function. Rejected because the VPS service already works and was chosen by the project owner.

### 10. Loading stays as it is

`db:push` already finds any `*_en_augmented_<xx>.json`. Because only valid files are published, loading during a run is safe. New languages stay invisible in the web app until they are added to `KNOWLEDGE_API_LANGS`.

## Risks / Trade-offs

- [Translation quality is poor in some languages] → Partners review a pilot before the full run, and each language can be loaded or left out separately.
- [The VPS is a single point of failure] → Nothing is submitted while it is down, and lost results expire and are requested again.
- [eTranslation may not retry a delivery that fails] → The two-hour limit covers it.
- [The queue limit is lower or different from what we inferred] → The quota response is authoritative and limits are configurable.
- [Sleep on the Mac pauses the run] → Results wait on the VPS. The documentation recommends `caffeinate`.
- [Loading 3,066 files is slow: the embedding cache is one JSON file, 11 MB today, that is rewritten after each new embedding, and would grow to about 50 MB] → Measure it with the pilot language, and batch those writes in a separate change if needed.
- [Semantic search may miss results: the vector index (`ivfflat`, `lists = 10`) was sized for about 200 documents, and the language filter is applied after the index picks candidates. With 24 languages, few candidates may be in the requested one] → Compare indexed and exact results after loading the pilot, and again before loading the rest. If they differ, change the index or its settings in a separate change.
- [Keyword search is weaker in the new languages: `ts_config_for_lang` maps only English, Spanish and Italian, so the others match exact word forms] → Accepted for loading. Map the languages PostgreSQL supports before enabling them in the web app.
- [Per-language embeddings become unnecessary if search moves to a single English index] → Accepted: they cost little and keep search working until then.

## Migration Plan

1. Deploy the relay next to the test one, on a new path and port. Switch, then remove the test service.
2. Run the pilot in French, review it, and load it.
3. Run the remaining 20 languages after the review.

**Rollback:** remove the files for the affected languages and delete their database rows by `lang`. English, Spanish and Italian are never touched. Gemini remains available as a manual alternative.
