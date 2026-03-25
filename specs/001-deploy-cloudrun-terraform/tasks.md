# Implementation Tasks: Standard Cloud Run Deployment Template

**Feature Branch**: `001-deploy-cloudrun-terraform`
**Spec**: [specs/001-deploy-cloudrun-terraform/spec.md](../spec.md)

## Dependencies

1.  **Phase 1 (Setup)**: Must be completed first to establish the project structure.
2.  **Phase 2 (Foundational)**: `artifact-registry` and `workload-identity` modules are prerequisites for the CI/CD pipeline.
3.  **Phase 3 (User Story 1)**: Depends on Foundational phase. Implements the "Hello World" app and Cloud Run module.
4.  **Phase 4 (User Story 2)**: Depends on Phase 3. Connects everything with GitHub Actions.

## Phase 1: Setup

**Goal**: Initialize the project repository structure and Terraform configuration.

- [ ] T001 Create root project directory structure including `app/`, `modules/`, and `.github/workflows/`
- [ ] T002 Create `.gitignore` for Terraform (`.terraform/`, `*.tfstate`, `*.tfvars`) and Node/Docker artifacts
- [ ] T003 Create root `variables.tf` defining `project_id`, `region`, `service_name`, and `github_repository`
- [ ] T004 Create root `outputs.tf` to expose Service URL and WIF details
- [ ] T005 Create root `versions.tf` to pin Terraform version (>= 1.5), Google provider version, and define GCS backend block
...
- [ ] T022 [US2] Implement `terraform apply` step in `deploy.yaml` passing the new image digest (SHA) as a variable to ensure Cloud Run updates
- [ ] T023 [US2] Add `terraform plan` step for Pull Requests in `deploy.yaml`

## Phase 5: Polish & Documentation

**Goal**: Finalize documentation and verify quality.

- [ ] T024 Create `README.md` with setup instructions, prerequisites, and WIF configuration guide
- [ ] T025 Run `terraform fmt -recursive` to ensure code style compliance
- [ ] T026 Add header comments to all `.tf` files explaining their purpose

## Implementation Strategy

1.  **MVP Scope**: Complete Phase 1, 2, and 3. This allows manual deployment of the infrastructure and the app.
2.  **Full Feature**: Complete Phase 4 to enable the automated CI/CD loop.
3.  **Parallelism**: Modules in Phase 2 can be developed in parallel. The App (T012/T013) can be developed in parallel with Infrastructure.

## Parallel Execution Examples

- **Developer A**: Works on `modules/artifact-registry` (T006-T008).
- **Developer B**: Works on `modules/workload-identity` (T009-T011).
- **Developer C**: Works on `app/` (T012-T013).
