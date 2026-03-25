# Implementation Tasks: Automated Terraform State Bucket Creation

**Feature Branch**: `003-auto-state-bucket`
**Spec**: [specs/003-auto-state-bucket/spec.md](../spec.md)

## Dependencies

1.  **Phase 1 (Setup)**: Prepare the `scripts/` directory.
2.  **Phase 2 (User Story 1)**: Implement the bootstrap script with logic for checking existence, creation, and configuration.
3.  **Phase 3 (Polish)**: Make the script executable and document its usage.

## Phase 1: Setup

**Goal**: Prepare the project structure for the new utility script.

- [ ] T001 Create `scripts/` directory if it does not exist (it should already be there, but verify)
- [ ] T002 Create empty `scripts/bootstrap-state.sh` file

## Phase 2: User Story 1 - Bootstrap Script

**Goal**: Implement the script to create and configure the GCS bucket.
**Spec Story**: [US1] Bootstrap Script for State Management

- [ ] T003 [P] [US1] Implement argument parsing in `scripts/bootstrap-state.sh` to accept PROJECT_ID, BUCKET_NAME, and optional REGION
- [ ] T004 [P] [US1] Implement "check if bucket exists" logic using `gcloud storage buckets describe` in `scripts/bootstrap-state.sh`
- [ ] T005 [P] [US1] Implement bucket creation logic using `gcloud storage buckets create` with UBLA and Location flags in `scripts/bootstrap-state.sh`
- [ ] T006 [P] [US1] Implement versioning configuration using `gcloud storage buckets update --versioning-enabled` in `scripts/bootstrap-state.sh`
- [ ] T007 [P] [US1] Add error handling for permission issues or missing gcloud CLI

## Phase 3: Polish & Documentation

**Goal**: Ensure the script is ready for use and documented.

- [ ] T008 Make `scripts/bootstrap-state.sh` executable (`chmod +x`)
- [ ] T009 Update root `README.md` Prerequisites section to include instructions on using `scripts/bootstrap-state.sh` before running Terraform
- [ ] T010 [P] Add comments to `scripts/bootstrap-state.sh` explaining the "chicken-and-egg" rationale

## Implementation Strategy

1.  **Single Sprint**: This feature is small enough to be implemented in one go.
2.  **MVP**: Focus on the happy path (create if missing) first, then add idempotency (check if exists).

## Parallel Execution Examples

- **Developer A**: Writes the script logic (T003-T007).
- **Developer B**: Updates documentation (T009).
