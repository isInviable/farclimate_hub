# Spec Delta

## Purpose

Defines how case studies are translated in bulk through an asynchronous machine translation service, so that long runs can be stopped, resumed, monitored and repaired without supervision.

## ADDED Requirements

### Requirement: Supported target languages

The system SHALL translate English case studies into bg, cs, da, de, el, et, fi, fr, ga, hr, hu, lt, lv, mt, nl, pl, pt, ro, sk, sl and sv. The operator SHALL be able to limit a run to selected languages, selected articles, or both.

#### Scenario: Run limited to one language
- **WHEN** the operator starts a run for `fr` only
- **THEN** only French translations are submitted

#### Scenario: Unsupported language requested
- **WHEN** the operator requests a language that is not supported
- **THEN** the command stops with an error that lists the supported languages, and submits nothing

### Requirement: Existing translations are protected

The system SHALL NOT overwrite a translation file that it did not produce.

#### Scenario: Spanish requested
- **WHEN** the operator requests `es` or `it`
- **THEN** the command rejects the request and leaves the existing files unchanged

#### Scenario: File from another source
- **WHEN** a translation file already exists for a pair and the ledger has no record of having produced it
- **THEN** the pair is skipped and reported, and the file is left unchanged

### Requirement: Persistent job state

The system SHALL keep a durable record of the state of each article and language pair, updated before and after every external action.

#### Scenario: Progress survives termination
- **WHEN** the process is killed at any point during a run
- **THEN** the state of every pair is still available to the next run

### Requirement: Resume after interruption

Starting a run SHALL continue from the recorded state. Pairs already completed SHALL NOT be submitted again.

#### Scenario: Stop and restart
- **WHEN** the operator stops a run with 40 of 100 pairs completed and starts it again
- **THEN** the 40 completed pairs are not resubmitted and work continues on the other 60

#### Scenario: Results arrive while stopped
- **WHEN** results are delivered to the relay while the command is not running
- **THEN** the next run collects them without submitting those pairs again

#### Scenario: Killed during submission
- **WHEN** the process is killed after the service accepts a request but before the response is recorded
- **THEN** the next run treats the pair as in flight and accepts its result if it arrives

### Requirement: Single active run

The system SHALL allow only one active run at a time for a given ledger.

#### Scenario: Second run started
- **WHEN** a run is started while another is active
- **THEN** the second one exits with an explanatory message and changes nothing

### Requirement: Source changes trigger retranslation

The system SHALL detect when the English text of a completed pair has changed and SHALL translate that pair again. The previous file SHALL remain in place until the new translation passes validation.

#### Scenario: English text edited
- **WHEN** the English full text of an article changes and a run is started
- **THEN** the article is translated again into every selected language

#### Scenario: Unrelated metadata edited
- **WHEN** only a field that is not translated changes
- **THEN** no pair is submitted again

### Requirement: Quota handling

When the service reports that its quota is exceeded, the system SHALL wait and continue later. A quota rejection SHALL NOT count as a failed attempt.

#### Scenario: Queue full
- **WHEN** a submission is rejected because of the quota
- **THEN** the pair stays pending with its attempt count unchanged, and is submitted after a pause

### Requirement: Fair use of the service queue

The system SHALL limit both the total number of open requests and the number open per language, so that a slow language cannot block the others.

#### Scenario: One slow language
- **WHEN** one language has reached its limit of open requests and none are being delivered
- **THEN** other languages continue to be submitted and completed

### Requirement: Lost results are detected

The system SHALL resubmit a pair whose result has not arrived within a configurable time limit, two hours by default. Each expiry SHALL count as a failed attempt.

#### Scenario: Result never arrives
- **WHEN** the time limit passes without a result
- **THEN** the pair is submitted again and the expiry is recorded

#### Scenario: Late result
- **WHEN** a result for an expired attempt arrives before the new one, and the English text has not changed
- **THEN** the late result is accepted, and any later duplicate is ignored

### Requirement: Connectivity failures are not translation failures

The system SHALL retry with increasing delays when the service or the relay cannot be reached, without counting failed attempts. It SHALL NOT submit work while the relay is unreachable.

#### Scenario: Network outage
- **WHEN** the network is unavailable for ten minutes during a run
- **THEN** the run continues when it returns, with no pair marked as failed because of the outage

#### Scenario: Relay unavailable
- **WHEN** the relay does not respond
- **THEN** submissions stop until it responds again

### Requirement: Credential errors stop the run

The system SHALL stop the run when the service or the relay rejects its credentials, leaving pending pairs unchanged.

#### Scenario: Invalid password
- **WHEN** the service rejects the credentials
- **THEN** the run stops with a clear message and no pair is marked as failed

### Requirement: Limited attempts and isolated failures

The system SHALL mark a pair as failed when it reaches the maximum number of attempts, three by default, or when the error cannot be solved by retrying. A failed pair SHALL NOT stop the rest of the run.

#### Scenario: Attempts exhausted
- **WHEN** a pair fails for the third time
- **THEN** it is marked as failed and the run continues with the remaining pairs

#### Scenario: Repeated validation failure
- **WHEN** two attempts for the same source text fail validation for the same reason
- **THEN** the pair is marked as failed without a third attempt

### Requirement: Failure records

The system SHALL record the reason, time and attempt number of every failed attempt.

#### Scenario: Reviewing a failure
- **WHEN** the operator asks for the failed pairs
- **THEN** each one is listed with its article, language, number of attempts and last reason

### Requirement: Retry only failures

The operator SHALL be able to return failed pairs to pending, optionally filtered by language or article, without affecting other pairs.

#### Scenario: Retry failed pairs
- **WHEN** 97 pairs are complete, 3 have failed, and the operator retries the failures
- **THEN** only those 3 are submitted

### Requirement: Progress reporting

The system SHALL report, for each language, how many pairs are pending, in flight, completed, completed with warnings and failed. Reporting SHALL work during an active run and SHALL NOT change any state.

#### Scenario: Status during a run
- **WHEN** the operator requests the status while a run is active
- **THEN** current counts are shown and the run is not affected

### Requirement: Exit status

A run SHALL finish successfully only when every selected pair is complete. Otherwise it SHALL return an error status.

#### Scenario: Finished with failures
- **WHEN** a run finishes with at least one failed pair
- **THEN** it prints a summary of the failures and returns an error status
