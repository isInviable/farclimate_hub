# Spec Delta

## Purpose

Defines the public service that receives asynchronous translation results and keeps them safe until the pipeline has collected and confirmed them.

## ADDED Requirements

### Requirement: Results are stored before acknowledgement

The relay SHALL accept success and failure notifications over HTTPS and SHALL store each one durably before replying with success.

#### Scenario: Result received
- **WHEN** the translation service delivers a result
- **THEN** the relay replies with success only after the result is stored

#### Scenario: Storage unavailable
- **WHEN** a result cannot be stored
- **THEN** the relay replies with an error

### Requirement: Results are kept until confirmed

The relay SHALL keep each result until the pipeline confirms that it has stored it. Collecting a result SHALL NOT remove it.

#### Scenario: Pipeline fails after collecting
- **WHEN** the pipeline collects a result and is killed before confirming it
- **THEN** the same result is available to the next run

#### Scenario: Confirmed result
- **WHEN** the pipeline confirms a result
- **THEN** the relay deletes it and does not return it again

#### Scenario: Repeated confirmation
- **WHEN** the pipeline confirms a result that has already been deleted
- **THEN** the relay replies with success

### Requirement: Collection in bounded batches

The relay SHALL return pending results from oldest to newest in batches of limited size, and SHALL indicate whether more are available.

#### Scenario: Large backlog
- **WHEN** more results are waiting than fit in one batch
- **THEN** the pipeline can collect all of them through consecutive requests

### Requirement: Access control

The relay SHALL require a secret to deliver results and a different secret to collect or confirm them.

#### Scenario: Collection without credentials
- **WHEN** a request to collect results has no valid secret
- **THEN** it is rejected and no content is returned

#### Scenario: Delivery secret used to collect
- **WHEN** the delivery secret is used to collect results
- **THEN** the request is rejected

### Requirement: Secrets are not logged

Neither the relay nor the web server in front of it SHALL write either secret to its logs.

#### Scenario: Delivery logged
- **WHEN** a result is delivered
- **THEN** no log on the server contains the delivery secret

### Requirement: Limited storage use

The relay SHALL delete unconfirmed results after a configurable period, 14 days by default, and SHALL reject deliveries larger than a configured size.

#### Scenario: Abandoned result
- **WHEN** a result has not been confirmed for longer than the retention period
- **THEN** it is deleted

### Requirement: Health check

The relay SHALL provide a health check that reports whether it can store results, without revealing any content.

#### Scenario: Disk full
- **WHEN** the relay cannot write to its storage
- **THEN** the health check reports a failure

### Requirement: Automatic recovery

The relay SHALL start with the server, restart after a failure, and keep unconfirmed results across restarts.

#### Scenario: Server restart
- **WHEN** the server restarts while results are waiting
- **THEN** the relay becomes available without intervention and still holds those results
