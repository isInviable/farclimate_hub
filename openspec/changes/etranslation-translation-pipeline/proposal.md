# Proposal

## Why

Case studies are available in English, Spanish and Italian, and the project needs them in all 24 official EU languages. eTranslation, the European Commission's machine translation service, is free, and tests showed that it preserves document structure when content is sent as HTML. However, those tests depended on a person watching the run and deciding what to do. Around 3,070 translations need a process that can be stopped, resumed and retried unattended.

## What Changes

- Add an eTranslation-based translation command for the 21 EU languages not yet covered: bg, cs, da, de, el, et, fi, fr, ga, hr, hu, lt, lv, mt, nl, pl, pt, ro, sk, sl, sv.
- Track every article and language pair in a persistent job ledger, so that a run can be stopped at any point and continued later.
- Handle quota limits, slow languages, lost results and network failures with fixed rules instead of manual decisions.
- Record the reason for every failure, and allow only failed translations to be retried.
- Validate each translation before publishing its file, and keep the raw result so that conversion fixes do not require translating again.
- Allow reviewers to supply fixed translations for the section headings that repeat across articles.
- Turn the test callback receiver on the VPS into a supported service that keeps results until the pipeline confirms it has stored them.
- Keep the current Spanish and Italian files, and the Gemini translation script, unchanged.

**Out of scope:**
- Enabling the new languages in the web app: interface text, language selector, fonts and the machine-translation notice.
- Changing search or embeddings. The existing load continues to create one embedding per language.
- Repairing the known defects in the Spanish and Italian files.
- Translating other sources, such as CORDIS.

## Capabilities

### New Capabilities

- `machine-translation-jobs`: how translation work is planned, submitted, tracked, resumed, retried and reported.
- `translated-content-integrity`: what a translation must preserve from the English source before its file is published.
- `translation-callback-relay`: how asynchronous results are received, retained and handed over to the pipeline.

### Modified Capabilities

- `knowledge-recipe`: the recipe translation cache applies only to translations made with an LLM. eTranslation keeps its raw results instead, as defined in `translated-content-integrity`.

The database load does not change. It already accepts any language and ignores the new field that identifies the translation engine.

## Impact

- **Pipeline:** a new command and supporting modules under `pipeline/`, with new Python dependencies for converting between Markdown and HTML. `translate_augmented.py` is not modified.
- **Infrastructure:** the `etr-relay` service on the VPS is updated. The pipeline depends on it, as eTranslation only delivers results to a public HTTPS address.
- **Data:** up to 3,066 new files in `pipeline/augmented/`, which is not tracked in git. Loading them adds the same number of rows to each per-language table, plus one Gemini embedding call per file.
- **Configuration:** the existing eTranslation credentials, plus the relay address and its secrets.
- **Documentation:** `pipeline/README.md` and `docs/multilingual-system.md`.
- **Overlapping work:** `fix-fulltext-translation-length-parity` is still open and defines `knowledge-translation`, which covers only the Gemini script. Its rules on chunking, caching and exact output fields do not apply to eTranslation, whose files follow `translated-content-integrity`. Either change can be archived first.
