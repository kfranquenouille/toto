# Data Model: CI/CD Pipeline for Docker and Terraform on GCP

**Feature**: 005-cicd-gcp-pipeline
**Status**: Draft

## GitHub Configuration

### 1. Environments
- `dev`: Automatic deployment on merge to `main`.
- `staging`: Automatic deployment on merge to `main` (after dev).
- `prod`: Manual approval required after merge to `main`.

### 2. GitHub Secrets (Repository-wide)
- `GCP_PROJECT_ID`: The ID of the GCP project where resources will be deployed.
- `GCP_WIF_PROVIDER_NAME`: The full name of the WIF provider (e.g., `projects/123/locations/global/workloadIdentityPools/github-pool/providers/github-provider`).
- `GCP_SERVICE_ACCOUNT_EMAIL`: The email of the service account assigned to the pipeline.

### 3. GitHub Variables (Repository-wide)
- `GCP_REGION`: Target region (e.g., `europe-west1`).
- `ARTIFACT_REGISTRY_REPO`: Name of the Artifact Registry repository.

## GCP Resources Required
- **Artifact Registry**: To store Docker images.
- **Service Account**: For CI/CD execution.
- **WIF Provider & Pool**: To allow GitHub to impersonate the Service Account.
- **IAM Bindings**: Appropriate roles for the Service Account (Cloud Run Admin, Artifact Registry Writer, Storage Admin for Terraform state).

## Workflow Triggers & Data Flow

### Application Workflow (`ci-cd-app.yml`)
1. **Trigger**: Push to any branch (build only) or `main` (build and push).
2. **Inputs**: Source code in `apps/hello-world/`.
3. **Outputs**: Docker image in Artifact Registry.

### Infrastructure Workflow (`ci-cd-infra.yml`)
1. **Trigger**: Pull Request (Terraform plan) or Push to `main` (Terraform apply).
2. **Inputs**: Terraform code in `envs/` and `backend/`.
3. **Outputs**: Updated GCP infrastructure state.
