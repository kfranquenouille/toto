# Implementation Tasks: Multi-Environment Production Setup

**Feature Branch**: `002-multi-env-setup`
**Spec**: [specs/002-multi-env-setup/spec.md](../spec.md)

## Dependencies

1.  **Phase 1 (Setup)**: Prepare the directory structure for multiple environments.
2.  **Phase 2 (Foundational)**: Refactor existing modules into a unified `service` module that handles monitoring and secrets.
3.  **Phase 3 (User Story 1)**: Implement environment isolation using directories and GCS backends.
4.  **Phase 4 (User Story 2)**: Implement Secret Manager integration and Least Privilege IAM.
5.  **Phase 5 (User Story 3)**: Implement Monitoring and Alerting modules.

## Phase 1: Setup

**Goal**: Prepare the project for multi-environment configuration.

- [ ] T001 Create `environments/` root directory and subdirectories for `dev/`, `staging/`, and `prod/`
- [ ] T002 Move any existing environment-specific variables from root to `environments/dev/terraform.tfvars`
- [ ] T003 Create `environments/dev/backend.tf` with GCS configuration (prefix: `terraform/state/dev`)
- [ ] T004 Create `environments/staging/backend.tf` with GCS configuration (prefix: `terraform/state/staging`)
- [ ] T005 Create `environments/prod/backend.tf` with GCS configuration (prefix: `terraform/state/prod`)

## Phase 2: Foundational Refactoring

**Goal**: Consolidate and enhance modules for production readiness.

- [ ] T006 [P] Refactor `modules/cloud-run` to support mounting secrets from Secret Manager (`modules/cloud-run/main.tf`)
- [ ] T007 [P] Enhance `modules/cloud-run/variables.tf` to include `env_vars` and `secret_vars` maps
- [ ] T008 [P] Implement `modules/monitoring/main.tf` for `google_monitoring_alert_policy` and `google_monitoring_notification_channel`
- [ ] T009 [P] Create `modules/monitoring/variables.tf` defining thresholds and notification targets
- [ ] T010 [P] Create `modules/monitoring/outputs.tf` to expose policy IDs

## Phase 3: User Story 1 - Environment Isolation

**Goal**: Deploy separate environments with distinct states and identities.
**Spec Story**: [US1] Environment Isolation

- [ ] T011 [US1] Create `environments/dev/main.tf` instantiating `service` and `workload-identity` modules with dev-specific settings
- [ ] T012 [US1] Create `environments/prod/main.tf` instantiating `service` and `workload-identity` modules with prod-specific settings
- [ ] T013 [US1] Implement dedicated Service Account creation within the `service` module (or via refactor of `workload-identity`)
- [ ] T014 [US1] Update `environments/dev/terraform.tfvars` with dev-specific Service Account name
- [ ] T015 [US1] Update `environments/prod/terraform.tfvars` with prod-specific Service Account name

## Phase 4: User Story 2 - Secure Secrets Management

**Goal**: Inject secrets securely and enforce least privilege.
**Spec Story**: [US2] Secure Secrets Management

- [ ] T016 [US2] Add IAM binding in `modules/cloud-run/main.tf` for `roles/secretmanager.secretAccessor` on the runtime SA
- [ ] T017 [US2] Implement logic in `modules/cloud-run/main.tf` to iterate over `secret_vars` and create `secret_volumes` or `secret_env`
- [ ] T018 [US2] Update root `variables.tf` to expose secret configuration to the environments

## Phase 5: User Story 3 - Monitoring & Alerting

**Goal**: Set up crash detection and error alerts with email notifications.
**Spec Story**: [US3] Monitoring & Alerting

- [ ] T019 [US3] Configure Log-Based Alert for "Container Terminated" in `modules/monitoring/main.tf`
- [ ] T020 [US3] Configure Metric-Based Alert for "5xx Error Rate > 10%" in `modules/monitoring/main.tf`
- [ ] T021 [US3] Integrate `monitoring` module into the environment `main.tf` files
- [ ] T022 [US3] Parameterize the `alert_email` in `environments/*/terraform.tfvars`

## Phase 6: Polish & CI/CD Integration

**Goal**: Ensure all environments are covered by the CI/CD pipeline.

- [ ] T023 Update `.github/workflows/deploy.yaml` to detect changed directories (e.g., `environments/dev` vs `environments/prod`) and run Terraform only for the affected environment
- [ ] T024 Create `environments/staging/terraform.tfvars` as a template for future use
- [ ] T025 Update `README.md` with multi-environment deployment instructions
- [ ] T026 [US3] Create a script `scripts/simulate-error.sh` to generate 5xx errors for verifying SC-004
- [ ] T024 Create `environments/staging/terraform.tfvars` as a template for future use
- [ ] T025 Update `README.md` with multi-environment deployment instructions

## Implementation Strategy

1.  **MVP First**: Focus on `dev` environment isolation (T001-T003, T011) and module refactoring (T006-T007).
2.  **Security Next**: Implement Secret Manager and IAM (T016-T017).
3.  **Observability Last**: Add monitoring and alerting once the core deployment is stable.

## Parallel Execution Examples

- **Developer A**: Refactors Cloud Run module for secrets (T006, T007).
- **Developer B**: Creates the Monitoring module (T008, T009).
- **Developer C**: Prepares environment directory structures (T001-T005).
