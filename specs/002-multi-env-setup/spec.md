# Feature Specification: Multi-Environment Production Setup

**Feature Branch**: `002-multi-env-setup`
**Created**: 2026-01-20
**Status**: Draft
**Input**: User description: "je veux aussi pouvoir utiliser un bucket GCP pour stocker l'etat terraform pour chaque type d'environnement (dev, staging et prod). Je veux aussi pouvoir utiliser des variables d'environnements, des secrets et aussi un compte de service dédié pour chaque environnement. Je veux aussi que les droits associés au compte de service soient minimaux. Il faut aussi du monitoring et de l'alerting par mail"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Environment Isolation (Priority: P1)

As a DevOps Engineer, I want to deploy to `dev`, `staging`, and `prod` using separate Terraform states and dedicated Service Accounts, so that a failure or security breach in one environment does not affect the others.

**Why this priority**: Core requirement for a production-grade setup.

**Independent Test**:
1.  Configure `dev` and `prod` environments in the repo.
2.  Deploy `dev`. Verify state file exists in the GCS bucket under a `dev/` prefix.
3.  Deploy `prod`. Verify state file exists under `prod/` prefix.
4.  Verify `dev` resources are owned/run by the `dev` Service Account, and `prod` by the `prod` SA.

**Acceptance Scenarios**:

1.  **Given** a configured `dev` environment, **When** I run `terraform apply`, **Then** the state is stored in the remote GCS bucket with the correct prefix/workspace.
2.  **Given** distinct Service Accounts for each env, **When** the Cloud Run service is deployed, **Then** it runs as the environment-specific Service Account (e.g., `sa-dev@...` vs `sa-prod@...`).
3.  **Given** environment-specific variables, **When** the app starts, **Then** it sees the correct values (e.g., `ENV=production`).

---

### User Story 2 - Secure Secrets Management (Priority: P1)

As a Security Officer, I want sensitive configuration (API keys, DB passwords) to be injected via Secret Manager and not visible in environment variables or code, so that secrets are protected at rest and in transit.

**Why this priority**: Essential security practice.

**Independent Test**:
1.  Create a secret in Google Secret Manager.
2.  Reference this secret in the Terraform config for Cloud Run.
3.  Deploy the service.
4.  Verify the application can read the secret value (e.g., via a safe debug endpoint or logs indicating success) without the value being exposed in the Cloud Run console configuration.

**Acceptance Scenarios**:

1.  **Given** a secret in Secret Manager, **When** Terraform provisions Cloud Run, **Then** it grants the Service Account `secretAccessor` permission *only* on that specific secret (or project-level if granular is too complex for template, but strictly limited).
2.  **Given** the service is running, **When** it accesses the mounted secret/env var, **Then** it retrieves the correct value.

---

### User Story 3 - Monitoring & Alerting (Priority: P2)

As an Operator, I want to receive an email alert if the application crashes or returns 5xx errors, so that I can react quickly to incidents.

**Why this priority**: Operational reliability.

**Independent Test**:
1.  Deploy the application.
2.  Simulate a failure (e.g., deploy a version that crashes or manually trigger a 500 error endpoint).
3.  Verify an email is received at the configured address.

**Acceptance Scenarios**:

1.  **Given** a deployed service, **When** the "Container Crash" or "High 5xx Rate" metric threshold is breached, **Then** an alert policy triggers a notification channel.
2.  **Given** the notification channel is configured, **When** triggered, **Then** an email is sent to the configured recipient(s).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The Terraform configuration MUST support multiple environments using a **directory-based structure** (e.g., `environments/dev/`, `environments/prod/`). Each environment must have its own backend configuration pointing to a distinct path/prefix in the GCS bucket to ensure state isolation.
- **FR-002**: The solution MUST allow defining distinct Service Accounts for each environment (`dev`, `staging`, `prod`).
- **FR-003**: The Service Accounts MUST adhere to the Principle of Least Privilege. They should NOT have `Editor` or `Owner` roles. They MUST only have permissions to:
    - Pull images (Artifact Registry Reader).
    - Write logs (Cloud Logging Writer).
    - Report metrics (Cloud Monitoring Metric Writer).
    - Access specific secrets (Secret Accessor).
- **FR-004**: The solution MUST support injecting configuration via:
    - Plain text Environment Variables (per environment).
    - Secrets from Google Secret Manager (referenced in Terraform).
- **FR-005**: The solution MUST include a Terraform module for Cloud Monitoring Alert Policies.
- **FR-006**: Default Alert Policies MUST include:
    - High Error Rate (5xx > Threshold).
    - Container Restart Count (CrashLoopBackOff detection).
- **FR-007**: The alerting configuration MUST support an email notification channel, parameterizable per environment.

### Key Entities

- **Environment Config**: Defines the specifics (project ID, region, machine type, env vars) for a deployment target.
- **Service Account**: The identity used by the Cloud Run service.
- **Alert Policy**: The definition of what constitutes an incident.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Deployment to 3 distinct environments (`dev`, `staging`, `prod`) results in 3 separate state objects in the GCS bucket.
- **SC-002**: A `terraform plan` for `prod` shows NO changes when `dev` is modified.
- **SC-003**: The Cloud Run Service Account has exactly 0 project-wide primitive roles (Owner/Editor/Viewer).
- **SC-004**: Simulating a 100% error rate triggers an email alert within 5 minutes (standard Cloud Monitoring latency).