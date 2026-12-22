# Tasks

## 1. Setup

- [ ] 1.1 Create the `pipeline/etranslation/` package and add `markdown-it-py`, `markdownify` and `beautifulsoup4` to `pipeline/requirements.txt`; verify a clean virtual environment installs and imports them
- [ ] 1.2 Add the relay address and both secrets to `.env.example` and a configuration module with the limits from design sections 5 and 6; verify a test reports each missing variable by name

## 2. Conversion and validation

- [ ] 2.1 Port Markdown-to-HTML conversion, including protected addresses and one block per field; verify tests on all 146 English articles show that the round trip keeps headings, lists, links and bold text
- [ ] 2.2 Port HTML-to-Markdown conversion with the spacing fix, and add the fix for bold text ending in punctuation; verify tests cover both cases from the prototype results
- [ ] 2.3 Implement blocking rules and warnings; verify one test per rule, and that the saved prototype documents give no blocking failures
- [ ] 2.4 Implement heading overrides and document their format in `pipeline/README.md`; verify a test replaces "Lifetime" and leaves other headings unchanged
- [ ] 2.5 Implement output files with atomic replacement and protection of files from other sources; verify tests for an interrupted write, an empty English summary, and an existing Gemini file

## 3. Ledger

- [ ] 3.1 Implement the SQLite schema, state changes and source hash; verify tests reject invalid state changes and that only translated fields affect the hash
- [ ] 3.2 Implement planning, which creates missing pairs and returns pairs with changed English text to pending; verify tests for new, unchanged and edited articles
- [ ] 3.3 Implement the single-run lock, released automatically if the process dies; verify a second process exits without changes, and that a run can start after the first is killed

## 4. Relay

- [ ] 4.1 Move the relay to `pipeline/etranslation/relay/` and add confirmation, bounded batches, separate secrets, retention and the storage check; verify a test for each scenario in `translation-callback-relay` that does not need a server
- [ ] 4.2 Add the service definition with a dedicated user, the Apache configuration without logging for its path, and deployment steps in a README; verify `apache2ctl configtest` passes on the VPS
- [ ] 4.3 Deploy it beside the test relay with new secrets; verify over HTTPS that health, delivery, collection and confirmation work, that results survive a service restart, and that no log contains the secrets
- [ ] 4.4 Remove the test relay, its data and its Apache configuration after confirming nothing uses it; verify the old address returns 404 and the other sites on the server still respond

## 5. Run engine

- [ ] 5.1 Implement the eTranslation and relay clients with the error classes from design section 6; verify a test for each class, including unknown error codes
- [ ] 5.2 Implement scheduling with global and per-language limits, rotation and quota pauses; verify a simulated language that never delivers does not block the others
- [ ] 5.3 Implement collection, matching by reference, expiry and publication; verify tests for late, repeated and outdated results
- [ ] 5.4 Implement the `run`, `status`, `retry` and `rebuild` commands with their exit codes; verify a test for each command, including `status` during an active run and rejection of `es` and `it`
- [ ] 5.5 Document the commands, configuration and recovery steps in `pipeline/README.md` and `docs/multilingual-system.md`; verify each documented command runs as written

## 6. Resilience tests

- [ ] 6.1 Build a simulated eTranslation service that can produce quota errors, failures, delays, lost and repeated results, and damaged documents; verify a run of 20 articles in 5 languages completes against it with no real requests
- [ ] 6.2 Kill the process at each point where state is saved and restart it; verify every pair finishes, no completed pair is submitted again, and no partial files exist
- [ ] 6.3 Simulate network and relay outages during a run; verify it recovers without marking pairs as failed

## 7. Pilot in French

- [ ] 7.1 Translate all 146 articles into French, stopping and resuming at least once; verify `status` shows 146 completed or lists a reason for each failure
- [ ] 7.2 Load French into a local copy of the database, recording the time taken; verify 146 French rows in full text and embeddings, and that English, Spanish and Italian text is unchanged
- [ ] 7.3 Compare semantic search with and without the vector index for a set of French, Spanish and Italian queries; verify the same documents are returned, or record the difference and propose a separate change before loading more languages
- [ ] 7.4 Prepare a review sheet with at least 5 French articles, their English text and the repeated headings; verify the reviewer can complete it without repository access
- [ ] 7.5 Record the reviewer's decision, add the agreed headings and run `rebuild`; verify the headings appear in the files and no translation request was sent

## 8. Remaining languages

- [ ] 8.1 With the pilot approved, translate the other 20 languages; verify `status` accounts for all 3,066 pairs and `retry` has been run on any failures
- [ ] 8.2 Produce a report by language with completed pairs, warnings, failures and length ratios; verify languages that differ clearly from the rest are listed for review
- [ ] 8.3 Back up the remote database and load the approved languages, with the project owner's confirmation; verify row counts by language and that Spanish and Italian text is unchanged

## Workflow follow-up

- Propose separate changes for enabling the languages in the web app, repairing the Spanish and Italian files, and section-level search with a single English index.
- Archive this change after the approved languages are loaded.
