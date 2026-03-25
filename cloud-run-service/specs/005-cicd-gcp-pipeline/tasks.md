# Tasks: CI/CD Pipeline for Docker and Terraform on GCP

**Feature**: 005-cicd-gcp-pipeline | **Date**: 2026-03-02
**Plan**: [specs/005-cicd-gcp-pipeline/plan.md]

## Implementation Strategy
We will follow an incremental approach:
1.  **Setup & Security**: Establish the authentication link between GitHub and GCP using Workload Identity Federation.
2.  **App Pipeline (US1)**: Build and push the application image to ensure we have artifacts to deploy.
3.  **Infra Pipeline (US2/US3)**: Implement infrastructure-as-code validation and deployment across multiple environments with appropriate gates.

## Phase 1: Setup
- [x] T001 Create GitHub workflows directory structure at .github/workflows/
- [x] T002 Initialize empty workflow files for ci-cd-app.yml and ci-cd-infra.yml

## Phase 2: Foundational
- [x] T003 Configure Workload Identity Federation authentication block template in .github/workflows/ci-cd-app.yml
- [x] T004 Validate GitHub repository secrets (GCP_PROJECT_ID, GCP_WIF_PROVIDER_NAME, GCP_SERVICE_ACCOUNT_EMAIL) in local documentation

## Phase 3: [US1] Automated Docker Build and Push
**Story Goal**: Build and push Docker image to GCP Artifact Registry on push to main.
**Independent Test**: Push to main and verify image existence in GCP Artifact Registry with Git SHA tag.

- [x] T005 [P] [US1] Implement Docker build-only job for feature branches in .github/workflows/ci-cd-app.yml
- [x] T006 [US1] Implement Docker build-and-push job for main branch in .github/workflows/ci-cd-app.yml
- [x] T007 [US1] Configure Docker tagging strategy (Git SHA + latest) in .github/workflows/ci-cd-app.yml

## Phase 4: [US2] Terraform Plan and Infrastructure Validation
**Story Goal**: Show Terraform plan on Pull Requests.
**Independent Test**: Open a PR and check for Terraform Plan output in the Action logs or PR comments.

- [x] T008 [P] [US2] Implement terraform init and terraform plan job for Pull Requests in .github/workflows/ci-cd-infra.yml
- [x] T009 [US2] Add step to output Terraform plan to GitHub Action summary in .github/workflows/ci-cd-infra.yml

## Phase 5: [US3] Multi-Environment Terraform Deployment
**Story Goal**: Deploy infrastructure to dev, staging, and prod with manual gates for prod.
**Independent Test**: Merge to main and verify deployment to dev/staging, then approve prod and verify prod update.

- [x] T010 [US3] Configure GitHub Environments (dev, staging, prod) in repository settings (Manual Step)
- [x] T011 [US3] Implement terraform apply for dev and staging environments in .github/workflows/ci-cd-infra.yml
- [x] T012 [US3] Implement terraform apply for prod environment with environment protection in .github/workflows/ci-cd-infra.yml
- [x] T013 [US3] Ensure Terraform state backend is correctly targeted per environment in .github/workflows/ci-cd-infra.yml

## Phase 6: Polish & Cross-cutting
- [x] T014 Verify end-to-end pipeline execution from code change to production deployment
- [x] T015 Update project README.md with CI/CD status badges and setup instructions

## Dependencies
US1 (App) and US2 (Infra Plan) are independent and can be done in parallel.
US3 (Infra Deploy) depends on US2 (Infra Plan) completion.

## Parallel Execution Examples
- [US1] T005 and [US2] T008 can be executed simultaneously as they touch different files.
