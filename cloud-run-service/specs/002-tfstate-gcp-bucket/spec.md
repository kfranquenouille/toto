# Feature Specification: GCP Bucket for Terraform State Storage

**Feature Branch**: `002-tfstate-gcp-bucket`  
**Created**: February 26, 2026  
**Status**: Draft  
**Input**: User description: "je veux que tu implemente un systeme pour que le tfstate soit stocker sur un bucket GCP. Il faut que le bucket gcp soit present avant de pouvoir deployer le module cloud-run. L'etat du bucket GCP n'a pas besoin d'etre stocker en l'occurence"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Backend Remote State Storage (Priority: P1)

As a DevOps engineer, I want to initialize a secure GCP bucket specifically for Terraform state storage before deploying any infrastructure, so that my team can collaborate safely with state locking.

**Why this priority**: Essential prerequisite for the entire infrastructure lifecycle.

**Independent Test**: Run the backend process and verify that a GCS bucket is created with the expected naming convention and that it is accessible for Terraform initialization.

**Acceptance Scenarios**:

1. **Given** no existing storage, **When** the backend command is executed, **Then** a GCS bucket is created in the specified GCP project.
2. **Given** a new bucket, **When** Terraform is initialized with the GCS backend, **Then** the initialization succeeds and a state file is created in the bucket.

---

### User Story 2 - Prevent State Loss via Versioning (Priority: P2)

As a Cloud Architect, I want the state bucket to have versioning enabled so that we can recover from accidental state corruption or deletion.

**Why this priority**: Critical for production stability and disaster recovery.

**Independent Test**: Upload a file to the bucket, modify it, and verify that previous versions are accessible.

**Acceptance Scenarios**:

1. **Given** a state bucket created by the system, **When** its properties are inspected, **Then** Object Versioning is confirmed as "Enabled".

---

### User Story 3 - Enforce State Locking (Priority: P3)

As a developer, I want Terraform to automatically lock the state during operations so that two people don't try to change the infrastructure simultaneously.

**Why this priority**: Prevents infrastructure corruption during concurrent runs.

**Independent Test**: Attempt to run two simultaneous `terraform apply` operations and verify the second one is blocked.

**Acceptance Scenarios**:

1. **Given** an active terraform operation, **When** another user starts an operation on the same state, **Then** the second user receives a "State Locked" error.

---

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST provide a way to create a GCS bucket for Terraform state without requiring an existing state file (Backend).
- **FR-002**: The GCS bucket name MUST be unique and follow a standard naming convention (e.g., `[PROJECT_ID]-tfstate`).
- **FR-003**: The GCS bucket MUST have Object Versioning enabled by default.
- **FR-004**: The system MUST configure the Terraform backend to use this bucket for all subsequent infrastructure deployments (Cloud Run).
- **FR-005**: Access to the state bucket MUST be restricted to authorized identities only (IAM).
- [x] FR-006: The system MUST locate the state bucket in the same region as the Cloud Run service to minimize latency.
- [x] FR-007: The system MUST use a temporary local Terraform state to create the GCS bucket, then migrate the state to the newly created bucket (Backend).

### Key Entities

- **State Bucket**: The GCS resource hosting the state files.
- **Backend Configuration**: The Terraform block defining where state is stored.
- **State Lock**: The mechanism used by GCS to prevent concurrent writes.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Successful bucket creation and Terraform initialization in under 2 minutes.
- **SC-002**: 100% of state files are stored remotely after the backend process.
- **SC-003**: No infrastructure changes can be made without an active state lock.
- **SC-004**: Previous versions of the state are available for recovery (at least 10 versions).
