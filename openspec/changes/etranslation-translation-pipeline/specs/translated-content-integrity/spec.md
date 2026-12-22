# Spec Delta

## Purpose

Defines what a machine-translated case study must preserve from its English source, so that incomplete or structurally damaged translations never reach the published files.

## ADDED Requirements

### Requirement: Output format compatibility

Each translation SHALL be written to `<stem>_en_augmented_<lang>.json` beside its English source, with `source_file`, `lang`, `title`, `subtitle`, `summary` and `fulltext`, plus `recipe` when the English recipe has content. It SHALL also identify the translation engine.

#### Scenario: Loaded by the existing process
- **WHEN** a French file is produced and the existing database load runs
- **THEN** its text and recipe are stored for `fr` without changes to the load process

#### Scenario: Field empty in English
- **WHEN** the English article has no summary
- **THEN** the translated summary is empty and this is not treated as an error

### Requirement: All translatable content is included

The system SHALL translate the title, subtitle, summary, full text and every non-empty recipe section, without truncating any of them.

#### Scenario: Longest article
- **WHEN** the longest article in the corpus is translated
- **THEN** every field that has content in English also has content in the translation

### Requirement: Structure is preserved

The full text and recipe sections SHALL keep the same sequence of heading levels and the same number of links as the English source.

#### Scenario: Heading lost
- **WHEN** a translated full text has one heading fewer than the English text
- **THEN** the translation fails validation

### Requirement: Web addresses are preserved

Every web address in the English text SHALL appear unchanged in the translation.

#### Scenario: Address containing a language code
- **WHEN** the English text includes an address containing `/en/`
- **THEN** the translated text contains exactly the same address

### Requirement: Emphasis renders correctly

The system SHALL correct spacing around bold and italic text so that emphasis markers are not visible to readers.

#### Scenario: Space inside bold text
- **WHEN** the service returns bold text with a trailing space inside the emphasis
- **THEN** the published Markdown renders it as bold without visible asterisks

#### Scenario: Bold text ending in punctuation
- **WHEN** bold text ends in a quotation mark and is followed directly by a letter
- **THEN** the published Markdown renders without visible asterisks

### Requirement: Validation before publication

The system SHALL publish a translation file only when it passes validation. Validation SHALL fail for missing fields, changed heading levels or link counts, altered addresses, or a full text shorter than half or longer than twice the English one.

#### Scenario: Invalid result
- **WHEN** a result has an empty full text although the English one has content
- **THEN** no file is written, any previous file is kept, and the reason is recorded

#### Scenario: Interrupted write
- **WHEN** the process is killed while a file is being written
- **THEN** no partial file is left at the published location

### Requirement: Minor differences are reported

Differences in the number of bold spans or list items, and visible emphasis markers, SHALL be recorded as warnings and SHALL NOT prevent publication.

#### Scenario: Merged bold text
- **WHEN** a translation has one bold span fewer than the English text and passes every other check
- **THEN** the file is published and the pair is counted as completed with warnings

### Requirement: Reviewed heading translations

Reviewers SHALL be able to define fixed translations of section headings for each language. When one exists for an English heading, it SHALL replace the machine translation of that heading.

#### Scenario: Heading override
- **WHEN** a reviewed translation exists for "Lifetime" in French
- **THEN** every French article uses it for that heading

#### Scenario: No override
- **WHEN** no reviewed translation exists for a heading
- **THEN** the machine translation is used

### Requirement: Rebuild without translating again

The system SHALL keep the raw result of every accepted delivery, and SHALL be able to regenerate and revalidate files from it without contacting the translation service.

#### Scenario: Reviewed headings added later
- **WHEN** reviewed headings are added after French has been translated and the operator rebuilds French
- **THEN** the files are updated and no translation request is sent

#### Scenario: Source changed since translation
- **WHEN** the English text has changed since the raw result was received
- **THEN** the pair is not rebuilt and is reported as needing translation
