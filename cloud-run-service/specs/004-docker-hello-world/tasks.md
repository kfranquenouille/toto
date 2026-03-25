# Tasks: Docker Hello World Web App

**Input**: Design documents from `/specs/004-docker-hello-world/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [x] T001 Create application directory structure in apps/hello-world/
- [x] T002 [P] Initialize Go module in apps/hello-world/go.mod

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core application logic setup

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T003 Create basic main.go skeleton in apps/hello-world/main.go

**Checkpoint**: Application foundation ready

---

## Phase 3: User Story 1 - View Hello World Message (Priority: P1) 🎯 MVP

**Goal**: Implement the web server logic serving "Hello World"

**Independent Test**: Run `go run apps/hello-world/main.go` and access `localhost:8080`

### Implementation for User Story 1

- [x] T004 [US1] Implement HTTP handler and server listening on port 8080 in apps/hello-world/main.go
- [x] T005 [P] [US1] Create basic documentation in apps/hello-world/README.md
- [x] T006 [US1] Verify local execution with `go run`

**Checkpoint**: User Story 1 functional (MVP)

---

## Phase 4: User Story 2 - Containerized Deployment (Priority: P2)

**Goal**: Package the application as a minimal Docker image

**Independent Test**: Build and run the container locally, verify response on port 8080

### Implementation for User Story 2

- [x] T007 [US2] Create multi-stage Dockerfile in apps/hello-world/Dockerfile
- [x] T008 [US2] Add build and run instructions to apps/hello-world/README.md
- [x] T009 [US2] Build the Docker image and verify its size
- [x] T010 [US2] Run the container and verify functionality on port 8080

**Checkpoint**: User Story 2 integrated - Application containerized

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Final formatting and documentation cleanup

- [x] T011 [P] Run `go fmt` on all Go files in apps/hello-world/
- [x] T012 Final documentation review in apps/hello-world/README.md

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: Initial structure creation.
- **Foundational (Phase 2)**: Depends on Phase 1 - MUST complete before US implementation.
- **User Stories (Phase 3+)**: Depend on Phase 2. Can be worked sequentially (P1 -> P2).

### User Story Dependencies

- **US1 (P1)**: The core application logic.
- **US2 (P2)**: Packages the logic from US1 into a container.

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Setup and Foundational.
2. Implement US1 to achieve a working Go web server.
3. Validate US1 independently.

### Incremental Delivery

1. Foundation ready.
2. Add US1 (MVP ready).
3. Add US2 (Containerization ready).
4. Final Polish.
