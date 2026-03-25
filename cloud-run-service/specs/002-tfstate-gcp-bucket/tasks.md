# Tasks: GCP Bucket for Terraform State Storage

**Input**: Design documents from `/specs/002-tfstate-gcp-bucket/`
**Prerequisites**: plan.md (required), spec.md (required), data-model.md, research.md, quickstart.md

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [X] T001 Create backend directory structure in backend/
- [X] T002 [P] Configure .gitignore to ignore local terraform state in backend/.gitignore

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core Terraform setup for the backend process

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Define provider and terraform version constraints in backend/versions.tf
- [X] T004 Setup input variables (project_id, region, bucket_name) in backend/variables.tf
- [X] T005 [P] Create initial main.tf with local state configuration in backend/main.tf
- [X] T006 Configure outputs (bucket_name, bucket_url) in backend/outputs.tf

**Checkpoint**: Foundation ready - user story implementation can now begin in priority order

---

## Phase 3: User Story 1 - Backend Remote State Storage (Priority: P1) 🎯 MVP

**Goal**: Create a secure GCS bucket using local Terraform and verify accessibility

**Independent Test**: Successfully create the bucket and verify its existence via gcloud or console

### Implementation for User Story 1

- [X] T007 [US1] Implement google_storage_bucket resource with basic config in backend/main.tf
- [X] T008 [US1] Enforce uniform_bucket_level_access and public_access_prevention in backend/main.tf
- [X] T009 [US1] Add project-specific bucket naming logic in backend/main.tf

**Checkpoint**: User Story 1 functional - GCS bucket exists and is secure

---

## Phase 4: User Story 2 - Prevent State Loss via Versioning (Priority: P2)

**Goal**: Enable object versioning on the state bucket

**Independent Test**: Upload a test file, modify it, and verify version history exists

### Implementation for User Story 2

- [X] T010 [US2] Add versioning block to the state bucket resource in backend/main.tf
- [X] T011 [US2] Set force_destroy to false for the state bucket in backend/main.tf

**Checkpoint**: User Story 2 complete - State bucket is protected against data loss

---

## Phase 5: User Story 3 - Enforce State Locking (Priority: P3)

**Goal**: Ensure the backend configuration is ready for state locking

**Independent Test**: Attempt simultaneous terraform operations on a test project using this backend

### Implementation for User Story 3

- [X] T012 [US3] Create README.md with backend configuration instructions for other modules in backend/README.md
- [X] T013 [US3] Add example backend.tf snippet to the backend documentation

**Checkpoint**: All user stories functional

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Final documentation and validation

- [X] T014 [P] Run `terraform fmt` on all files in backend/
- [X] T015 Run `terraform validate` in backend/
- [X] T016 Verify quickstart.md instructions against the final implementation
- [X] T017 [P] Clean up any temporary debug information

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: Can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion
- **User Stories (Phase 3+)**: All depend on Foundational phase completion
- **Polish (Final Phase)**: Depends on all user stories being complete

### User Story Dependencies

- **US1 (P1)**: The core creation task - Must happen before US2 and US3
- **US2 (P2)**: Modifies the resource created in US1
- **US3 (P3)**: Documentation and guidance based on US1/US2

### Parallel Opportunities

- T002, T003 can run in parallel
- T005, T006 can run in parallel
- T014, T017 can run in parallel

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational
3. Complete Phase 3: User Story 1
4. **STOP and VALIDATE**: Verify bucket creation manually

### Incremental Delivery

1. Foundation ready
2. Add US1 (MVP!)
3. Add US2 (Versioning)
4. Add US3 (Locking Documentation)
5. Final Polish
