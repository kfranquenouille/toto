# Quickstart: CI/CD Pipeline for Docker and Terraform on GCP

**Feature**: 005-cicd-gcp-pipeline

## Prerequisites
1.  **GCP Project** with billing enabled.
2.  **Artifact Registry repository** created in your GCP project.
3.  **Workload Identity Federation (WIF)** configured for the GitHub repository.

## Setup Instructions

### 1. Configure GitHub Secrets
Add the following secrets to your GitHub repository:
- `GCP_PROJECT_ID`: Your Google Cloud Project ID.
- `GCP_WIF_PROVIDER_NAME`: Full path to your WIF provider.
- `GCP_SERVICE_ACCOUNT_EMAIL`: The CI/CD Service Account email.

### 2. Configure GitHub Variables
Add the following variables:
- `GCP_REGION`: The region (e.g., `europe-west1`).
- `ARTIFACT_REGISTRY_REPO`: The name of the Artifact Registry repo.

### 3. Deploy Application Code
Push any changes to the `apps/hello-world/` directory. The pipeline will automatically build and push the Docker image.

### 4. Deploy Infrastructure Code
- Open a Pull Request for changes in `envs/` or `backend/`. Review the Terraform Plan output on the PR.
- Merge the Pull Request to deploy to `dev` and `staging`.
- Approve the deployment manually in the GitHub Actions tab for the `prod` environment.

## Troubleshooting
- **Permission Errors**: Ensure the Service Account has `roles/iam.workloadIdentityUser` for the WIF pool and necessary roles for Terraform/Docker actions.
- **WIF Issues**: Verify the `subject` claim in the WIF provider configuration matches the GitHub repository path (`repo:OWNER/REPO`).
