# Feature Specification: CI/CD Pipeline for Docker and Terraform on GCP

**Feature Branch**: `005-cicd-gcp-pipeline`  
**Created**: 2026-03-02  
**Status**: Draft  
**Input**: User description: "maintenant je veux faire la chaine de CI/CD qui me permettra de faire le build de l'image docker, push l'image dans l'artifact registry GCP mais aussi de deployer le code terraform sur les différents environnements"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Automated Docker Build and Push (Priority: P1)

As a developer, I want my Docker image to be automatically built and pushed to the GCP Artifact Registry whenever I push code, so that I have a consistent and versioned artifact ready for deployment.

**Why this priority**: This is the foundation of the delivery pipeline. Without the container image, no application can be deployed.

**Independent Test**: Can be tested by pushing a change to the application code and verifying that a new tagged image appears in the GCP Artifact Registry.

**Acceptance Scenarios**:

1. **Given** a new commit is pushed to a feature branch, **When** the CI pipeline runs, **Then** a Docker image is built and pushed to the registry with a unique tag (e.g., git SHA).
2. **Given** a build fails (e.g., syntax error in Dockerfile), **When** the CI pipeline runs, **Then** the developer is notified and no image is pushed to the registry.

---

### User Story 2 - Terraform Plan and Infrastructure Validation (Priority: P2)

As a developer, I want to see the impact of my infrastructure changes (Terraform plan) before they are applied, so that I can avoid accidental deletions or misconfigurations.

**Why this priority**: Critical for infrastructure stability and safety. It allows for peer review of infrastructure changes.

**Independent Test**: Can be tested by opening a Pull Request and verifying that a Terraform Plan output is automatically generated and attached to the PR.

**Acceptance Scenarios**:

1. **Given** a Pull Request with changes in the `backend/` or `envs/` directories, **When** the CI pipeline runs, **Then** a `terraform plan` is executed for each affected environment and the output is visible.
2. **Given** an invalid Terraform configuration, **When** the CI pipeline runs, **Then** the plan fails and the PR is marked as failing validation.

---

### User Story 3 - Multi-Environment Terraform Deployment (Priority: P1)

As an operator, I want the infrastructure code to be automatically applied to the target environments once the code is merged, so that the environments stay in sync with the repository state.

**Why this priority**: Core requirement for continuous delivery of infrastructure.

**Independent Test**: Can be tested by merging a PR into the main branch and verifying that the resources are updated in the corresponding GCP project.

**Acceptance Scenarios**:

1. **Given** a merge into the `main` branch, **When** the pipeline runs, **Then** `terraform apply` is executed for the `dev` and `staging` environment(s).
2. **Given** a deployment to the production environment, **When** the pipeline starts, **Then** a manual approval step is required before the changes are applied to production.

---

### Edge Cases

- **Concurrent Deployments**: How does the system handle two developers merging different changes at the same time? (Terraform state locking).
- **Registry Cleanup**: How long are old Docker images kept in the Artifact Registry?
- **Authentication Failure**: How does the pipeline handle expired or insufficient GCP credentials?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST build a Docker image from the `apps/hello-world/` directory on every push.
- **FR-002**: System MUST push the built Docker image to the GCP Artifact Registry.
- **FR-003**: System MUST tag Docker images with the Git commit SHA for traceability.
- **FR-004**: System MUST perform `terraform init` and `terraform plan` for all environments on Pull Requests.
- **FR-005**: System MUST perform `terraform apply` on the main branch for authorized environments.
- **FR-006**: System MUST use Workload Identity Federation to securely authenticate with GCP from the CI/CD pipeline.
- **FR-007**: System MUST support multiple environments (dev, staging, prod).

### Key Entities *(include if feature involves data)*

- **Container Image**: Represented by its name, tag (Git SHA), and location in GCP Artifact Registry.
- **Infrastructure State**: The Terraform state files stored remotely (GCS bucket).
- **Environment**: A logical grouping of infrastructure resources (e.g., dev, staging, prod).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A full build and push cycle (Docker) completes in under 5 minutes.
- **SC-002**: 100% of successful merges to the main branch result in an updated infrastructure state for the dev environment.
- **SC-003**: Deployment failures are detected and reported within 60 seconds of occurrence.
- **SC-004**: No manual intervention is required for the `dev` environment deployment cycle.
