# Feature Specification: Automated Terraform State Bucket Creation

**Feature Branch**: `003-auto-state-bucket`
**Created**: 2026-01-20
**Status**: Draft
**Input**: User description: "ajoute moi le necessaire afin de creer automatiquement le bucket GCP qui permettra de stocker le fichier d'état des environnements"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Bootstrap Script for State Management (Priority: P1)

As a DevOps Engineer setting up a new project, I want a script to automatically create the GCS bucket for Terraform state, so that I don't have to manually create it in the Google Cloud Console before running Terraform.

**Why this priority**: Removes a manual prerequisite step, streamlining the setup process (SC-001 from Feature 001).

**Independent Test**:
1.  Run the bootstrap script with a project ID and bucket name.
2.  Verify the bucket exists in GCS with versioning enabled.
3.  Run `terraform init` in an environment configured to use this bucket.

**Acceptance Scenarios**:

1.  **Given** a GCP project where the bucket does NOT exist, **When** I run the bootstrap script, **Then** the bucket is created with versioning enabled and uniform bucket-level access.
2.  **Given** the bucket already exists, **When** I run the script, **Then** it exits gracefully (or reports success) without error.
3.  **Given** the bucket is created, **When** I initialize Terraform with this bucket as backend, **Then** the initialization succeeds.

---

### Edge Cases

- **Permission Denied**: Script must report if the authenticated user lacks `storage.buckets.create` permission.
- **Bucket Name Conflict**: If the bucket name is taken by another project (global namespace), the script must report a clear error.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The solution MUST provide a script (e.g., `scripts/bootstrap-state.sh`) to provision a GCS bucket.
- **FR-002**: The bucket MUST be configured with **Object Versioning** enabled to allow state recovery.
- **FR-003**: The bucket MUST enforce **Uniform Bucket-Level Access** for security.
- **FR-004**: The script MUST verify if the bucket already exists before attempting creation to be idempotent.
- **FR-005**: The script MUST accept the `PROJECT_ID` and `BUCKET_NAME` as arguments or environment variables.
- **FR-006**: The script MUST use `gcloud storage` commands to check for existence and create the bucket. This avoids the "chicken-and-egg" problem by not requiring Terraform state for the storage infrastructure itself.
- **FR-007**: The script MUST be located in `scripts/bootstrap-state.sh` and be executable.

### Key Entities

- **State Bucket**: The GCS storage container for `.tfstate` files.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A user can initialize a fresh environment's Terraform state without opening the GCP Console.
- **SC-002**: The created bucket has versioning enabled (verified via `gcloud storage buckets describe`).