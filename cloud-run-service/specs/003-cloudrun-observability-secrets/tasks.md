# Tasks: Cloud Run Observability & Secrets

**Input**: Design documents from `/specs/003-cloudrun-observability-secrets/`
**Prerequisites**: plan.md (required), spec.md (required), data-model.md, research.md

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Module updates and variable definitions

- [X] T001 [P] Add secret mapping and observability variables in modules/cloud-run/variables.tf
- [X] T002 [P] Configure monitoring notification channel variable in modules/cloud-run/variables.tf

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core logic for secret and monitoring integration

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Implement IAM role assignment for Secret Manager in modules/cloud-run/main.tf
- [X] T004 Setup initial Cloud Monitoring notification channel in modules/cloud-run/main.tf

**Checkpoint**: Foundations ready - feature implementation can now begin

---

## Phase 3: User Story 1 - Secure Secret Management (Priority: P1) 🎯 MVP

**Goal**: Map Secret Manager secrets to Cloud Run environment variables

**Independent Test**: Deploy a service with a dummy secret and verify access in the container

### Implementation for User Story 1

- [X] T005 [US1] Add dynamic `secret_volumes` or `env` block logic in modules/cloud-run/main.tf
- [X] T006 [P] [US1] Update module outputs to include secret access status in modules/cloud-run/outputs.tf
- [X] T007 [US1] Verify secret mapping with `terraform validate`

**Checkpoint**: User Story 1 functional - Secrets are securely passed to the container

---

## Phase 4: User Story 2 - Integrated Observability (Priority: P2)

**Goal**: Enable logging and metrics visibility

**Independent Test**: Verify logs and CPU/RAM metrics in GCP console post-deployment

### Implementation for User Story 2

- [X] T008 [US2] Ensure Cloud Run log/metrics export is active in modules/cloud-run/main.tf
- [X] T009 [P] [US2] Add observability related variables documentation in modules/cloud-run/variables.tf

**Checkpoint**: User Story 2 integrated - Service health is visible in console

---

## Phase 5: User Story 3 - Automated Email Alerting (Priority: P3)

**Goal**: Setup Uptime Checks and Alert Policies with email notifications

**Independent Test**: Trigger a failure and verify email delivery

### Implementation for User Story 3

- [X] T010 [US3] Implement `google_monitoring_uptime_check_config` in modules/cloud-run/main.tf
- [X] T011 [US3] Implement `google_monitoring_alert_policy` for service uptime in modules/cloud-run/main.tf
- [X] T012 [P] [US3] Add alert related outputs in modules/cloud-run/outputs.tf

**Checkpoint**: All user stories functional - Alerting system active

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Final documentation and formatting

- [X] T013 Update modules/cloud-run/README.md with new features and variables
- [X] T014 [P] Run `terraform fmt` on all modified files
- [X] T015 Run full validation in envs/dev/

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies
- **Foundational (Phase 2)**: Depends on Phase 1
- **User Stories (Phase 3+)**: All depend on Phase 2
- **Polish (Final Phase)**: Depends on all user stories

### User Story Dependencies

- **US1 (P1)**: Prerequisite for secure deployments
- **US2 (P2)**: Independent but recommended after US1
- **US3 (P3)**: Depends on US2 (Uptime check needs monitoring)

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 & 2
2. Implement US1 (Secret Management)
3. Validate secret access manually

### Incremental Delivery

1. Foundation ready
2. Add US1 (Secrets) -> MVP!
3. Add US2 (Observability)
4. Add US3 (Alerting)
5. Final Polish
