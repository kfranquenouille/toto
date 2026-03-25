# Feature Specification: Cloud Run Observability & Secrets

**Feature Branch**: `003-cloudrun-observability-secrets`  
**Created**: February 26, 2026  
**Status**: Draft  
**Input**: User description: "je veux maintenant ajouter des paramètres a mon module cloud-run un secret manager pour les secrets et l'activation des log, du monitoring et de l'alerting par mail. Le tout doit avoir les droits suffisants pour faire cela"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Secure Secret Management (Priority: P1)

As a developer, I want to securely pass sensitive information (API keys, passwords) to my Cloud Run service without exposing them in plain text, so that my application remains secure.

**Why this priority**: Core security requirement for production applications.

**Independent Test**: Deploy a service that uses a secret from Secret Manager and verify that the application can read its value at runtime.

**Acceptance Scenarios**:

1. **Given** a secret exists in GCP Secret Manager, **When** the service is deployed with the secret mapping, **Then** the container can access the secret value.
2. **Given** a service account for Cloud Run, **When** the module is applied, **Then** the service account has the `roles/secretmanager.secretAccessor` role for the specified secrets.

---

### User Story 2 - Integrated Observability (Priority: P2)

As an operations engineer, I want to have visibility into my service's logs and performance metrics (CPU, Memory) directly in the GCP console, so that I can monitor its health.

**Why this priority**: Essential for troubleshooting and performance optimization.

**Independent Test**: Navigate to the Cloud Run "Logs" and "Metrics" tabs in the GCP console after deployment and verify data is flowing.

**Acceptance Scenarios**:

1. **Given** a deployed service, **When** requests are sent to the URL, **Then** logs appear in Cloud Logging.
2. **Given** a running service, **When** inspected in Cloud Monitoring, **Then** CPU and Memory utilization metrics are visible.

---

### User Story 3 - Automated Email Alerting (Priority: P3)

As a DevOps engineer, I want to receive an automated email notification if my Cloud Run service becomes unavailable or fails health checks, so that I can respond immediately to incidents.

**Why this priority**: Critical for maintaining high availability.

**Independent Test**: Manually trigger a service failure (e.g., deploy a crashing image) and verify an email notification is sent to the configured address.

**Acceptance Scenarios**:

1. **Given** a valid email address, **When** an uptime check fails, **Then** an alert is triggered and an email is sent.

---

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The module MUST support mapping Secret Manager secrets to container environment variables.
- **FR-002**: The module MUST automatically grant the Cloud Run Service Account the necessary IAM permissions to access mapped secrets.
- **FR-003**: The module MUST enable Cloud Logging and Cloud Monitoring for the service.
- **FR-004**: The module MUST support creating an Uptime Check for the service.
- **FR-005**: The module MUST support creating an Alert Policy with email notifications.
- **FR-006**: The module MUST mount secrets as environment variables in the container.
- **FR-007**: The module MUST support a single email address for alert notifications via a dedicated variable.

### Key Entities

- **Secret Mapping**: Configuration linking a Secret Manager secret to a container variable.
- **Alert Policy**: Rules defining when a notification should be triggered.
- **Notification Channel**: The email destination for alerts.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Secrets are successfully retrieved by the application in 100% of valid deployments.
- **SC-002**: Metrics and Logs are available in the console within 2 minutes of the first request.
- **SC-003**: Email alerts are delivered within 5 minutes of a sustained service failure.
