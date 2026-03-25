# Tasks: Terraform Cloud Run Module

**Input**: Design documents from `/specs/001-terraform-cloudrun-module/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [x] T001 Create module directory structure in modules/cloud-run/
- [x] T002 [P] Initialize git repository (if not already done)
- [x] T003 [P] Configure .gitignore for Terraform in modules/cloud-run/.gitignore

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T004 Define provider and backend configuration in modules/cloud-run/versions.tf
- [x] T005 [P] Setup foundational variables (project_id, region) in modules/cloud-run/variables.tf
- [x] T006 [P] Create service account management logic in modules/cloud-run/main.tf
- [x] T007 Configure initial TFLint and Terraform Validate checks

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Deploy a Simple Web Application (Priority: P1) 🎯 MVP

**Goal**: Deploy a Docker application to Cloud Run V2

**Independent Test**: Use a public image (e.g., NGINX) to verify the service URL returns a 200 OK.

### Implementation for User Story 1

- [x] T008 [P] [US1] Define Cloud Run V2 resource in modules/cloud-run/main.tf
- [x] T009 [P] [US1] Add core input variables (service_name, image_path) in modules/cloud-run/variables.tf
- [x] T010 [US1] Implement basic service outputs (id, url) in modules/cloud-run/outputs.tf
- [x] T011 [US1] Verify deployment with `terraform validate` and `terraform plan`

**Checkpoint**: User Story 1 functional (MVP)

---

## Phase 4: User Story 2 - Configure Application Environment (Priority: P2)

**Goal**: Pass environment variables and resource limits to the container

**Independent Test**: Deploy an app that echoes an environment variable and verify its value.

### Implementation for User Story 2

- [x] T012 [P] [US2] Add resource limit variables (cpu, memory) in modules/cloud-run/variables.tf
- [x] T013 [P] [US2] Add environment variables map in modules/cloud-run/variables.tf
- [x] T014 [US2] Update Cloud Run V2 resource with resource limits and env blocks in modules/cloud-run/main.tf

**Checkpoint**: User Story 2 integrated with US1

---

## Phase 5: User Story 3 - Secure Service Access (Priority: P3)

**Goal**: Control public vs private access to the service

**Independent Test**: Deploy a private service and verify 403 response for unauthenticated requests.

### Implementation for User Story 3

- [x] T015 [P] [US3] Add `allow_public_access` boolean variable in modules/cloud-run/variables.tf
- [x] T016 [US3] Implement conditional IAM member for `allUsers` in modules/cloud-run/main.tf
- [x] T017 [P] [US3] Add VPC Connector variable and logic (optional) in modules/cloud-run/variables.tf and modules/cloud-run/main.tf

**Checkpoint**: All user stories functional and secured

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Final documentation and quality checks

- [x] T018 Generate module documentation using terraform-docs in modules/cloud-run/README.md
- [x] T019 [P] Perform final code formatting with `terraform fmt -recursive`
- [x] T020 Run full validation against quickstart.md example

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: Initial structure creation.
- **Foundational (Phase 2)**: Depends on Phase 1 - MUST complete before US implementation.
- **User Stories (Phase 3+)**: Depend on Phase 2. Can be worked sequentially (P1 -> P2 -> P3).

### User Story Dependencies

- **US1 (P1)**: The base deployment logic.
- **US2 (P2)**: Extends US1 with configuration options.
- **US3 (P3)**: Extends US1 with security/networking options.

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Setup and Foundational.
2. Implement US1 to achieve a working Cloud Run deployment.
3. Validate US1 independently.

### Incremental Delivery

1. Foundation ready.
2. Add US1 (MVP ready).
3. Add US2 (Configuration ready).
4. Add US3 (Security ready).
5. Final Polish.
