## MODIFIED Requirements

### Requirement: Cache recipe translation on disk

When recipes are translated with an LLM, the pipeline SHALL persist the results in a JSON cache file under `pipeline/caches/` separate from `translation_cache.json` and `recipe_extraction_cache.json`. Cache keys SHALL include a version prefix, the target language code, and a stable fingerprint of the English `ingredients` payload so unchanged English inputs reuse cached translations without calling the LLM. Recipes translated with eTranslation SHALL NOT use this cache; `translated-content-integrity` defines how their raw results are kept and reused.

#### Scenario: Cache hit skips recipe translation API

- **WHEN** the same English `recipe.ingredients` and target `lang` are processed again by the LLM translation script with an unchanged cache version
- **THEN** the translated `ingredients` are loaded from the cache file without a new LLM request for recipe translation
