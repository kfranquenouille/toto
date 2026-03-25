# Feature Specification: Standard Cloud Run Deployment Template

**Feature Branch**: `001-deploy-cloudrun-terraform`
**Created**: 2026-01-20
**Status**: Draft
**Input**: User description: "je veux creer un Template standard pour déployer une application sur Google Cloud Run via Terraform"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Initial Project Bootstrap & Deployment (Priority: P1)

As a Developer starting a new project, I want to use a standard template to deploy a "Hello World" application to Google Cloud Run, so that I can have a running environment in minutes without writing boilerplate infrastructure code.

**Why this priority**: It is the core value proposition: reducing setup time and enforcing standards from Day 1.

**Independent Test**:
1.  Clone the repository.
2.  Configure GCP credentials (secrets).
3.  Run the deployment pipeline.
4.  Verify the "Hello World" app is serving traffic on a public URL.

**Acceptance Scenarios**:

1.  **Given** a fresh checkout of the template and valid GCP credentials, **When** I trigger the deployment pipeline, **Then** Terraform provisions a Cloud Run service and Artifact Registry.
2.  **Given** the deployment completes, **When** I access the Cloud Run URL, **Then** I see the "Hello World" application response.

---

### User Story 2 - Automated CI/CD Pipeline (Priority: P1)

As a DevOps Engineer, I want changes to the application code to be automatically built, tested, and deployed to Cloud Run via GitHub Actions, so that the deployment process is reliable, repeatable, and requires no manual intervention.

**Why this priority**: Enforces the "Automated CI/CD" principle from the Constitution.

**Independent Test**:
1.  Make a visible change to the "Hello World" HTML/text.
2.  Push to the `main` branch.
3.  Observe GitHub Actions execution.
4.  Verify the change is live on Cloud Run.

**Acceptance Scenarios**:

1.  **Given** a code change pushed to `main`, **When** the pipeline runs, **Then** a new Docker image is built and pushed to Artifact Registry with a unique tag (e.g., SHA).
2.  **Given** the new image is pushed, **When** Terraform applies the changes, **Then** the Cloud Run service is updated to use the new image revision.
3.  **Given** a Pull Request is opened, **When** the pipeline runs, **Then** `terraform plan` and unit tests execute, but NO deployment occurs.

---

### Edge Cases

- **Invalid Terraform Config**: The pipeline must fail during the `plan` or `validate` stage if Terraform syntax is incorrect.
- **Deployment Failure**: If Cloud Run fails to start the new revision, the pipeline must report failure.
- **Missing Secrets**: The documentation must clearly state which GitHub Secrets are required; the pipeline should fail gracefully if they are missing.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The solution MUST include a Terraform module to provision a Google Cloud Run service.
- **FR-002**: The solution MUST include a Terraform module (or resource) to provision a Google Artifact Registry repository (Docker).
- **FR-003**: The solution MUST include a simple "Hello World" application (Dockerized) to serve as a placeholder.
- **FR-004**: The solution MUST include a GitHub Actions workflow `.github/workflows/deploy.yaml` that handles Build, Push, and Deploy.
- **FR-005**: The GitHub Actions workflow MUST support authentication to GCP via **Workload Identity Federation**. This is the required "Best Practice" method to ensure security (no long-lived keys stored in GitHub). The Terraform code MUST provision the necessary Workload Identity Pool and Provider.
- **FR-006**: The Terraform configuration MUST allow customizing the Service Name and Region via variables.
- **FR-007**: The deployment process MUST NOT require any manual steps in the GCP Console after initial project/SA setup.

### Key Entities

- **Cloud Run Service**: The compute resource running the container.
- **Artifact Registry Repo**: The storage for Docker images.
- **GitHub Action Workflow**: The orchestrator of the deployment.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A user can go from "Clone" to "Live URL" in under 15 minutes (excluding GCP project creation time).
- **SC-002**: The `terraform apply` command executes with 0 errors on a fresh GCP project.
- **SC-003**: The GitHub Actions pipeline completes successfully (Green) for both PRs (Plan/Test) and Main (Apply/Deploy).
- **SC-004**: The deployed application scores 100% on uptime during the deployment of a new revision (Cloud Run zero-downtime deployment capabilities utilized).