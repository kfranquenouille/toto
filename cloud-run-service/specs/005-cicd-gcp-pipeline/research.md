# Research: CI/CD Pipeline for Docker and Terraform on GCP

**Feature**: 005-cicd-gcp-pipeline
**Status**: Completed

## Technical Decisions

### 1. CI/CD Platform
- **Decision**: GitHub Actions
- **Rationale**: Direct integration with the source control, free for public/standard repos, and extensive library of official actions for GCP and Terraform.
- **Alternatives considered**: Google Cloud Build (rejected for higher complexity and overhead in this specific context).

### 2. Authentication (GCP to GitHub)
- **Decision**: Workload Identity Federation (WIF)
- **Rationale**: As requested by the user and recommended by Google. Eliminates the need for long-lived Service Account keys (JSON) in GitHub Secrets.
- **Details**: Requires a Workload Identity Pool and Provider configured on GCP side, pointing to the GitHub repository.

### 3. Workflow Structure
- **Decision**: Two separate workflows:
  - `ci-cd-app.yml`: Build/Push Docker image to Artifact Registry.
  - `ci-cd-infra.yml`: Plan/Apply Terraform for dev, staging, and prod.
- **Rationale**: Separation of concerns. App changes don't always require infra changes and vice-versa.
- **Alternatives considered**: Monolithic workflow (rejected as it's harder to maintain and debug).

### 4. Terraform Environment Management
- **Decision**: Use GitHub Environments (`dev`, `staging`, `prod`) with environment-specific secrets and protection rules.
- **Rationale**: Allows for manual approval for the `prod` environment as specified in the requirements.
- **Terraform State**: Backend GCS configured in `backend/` and `envs/`.

### 5. Docker Image Tagging
- **Decision**: Use Git Commit SHA + `latest` (only for the target env).
- **Rationale**: Ensures traceability and allows rolling back to a specific commit.

## Key Dependencies
- `google-github-actions/auth@v2`: For WIF authentication.
- `docker/build-push-action@v5`: For container builds.
- `hashicorp/setup-terraform@v3`: For Terraform execution.

## Research Findings & Best Practices
- **Security**: Minimize permissions of the Service Account used by WIF (Least Privilege).
- **Reliability**: Use Terraform state locking (GCS backend does this by default).
- **Visibility**: Post Terraform plan output as a comment on Pull Requests for easier review.
