# Cloud Run Terraform Template (Multi-Environment)

A standard template to deploy a Dockerized application to Google Cloud Run using Terraform and GitHub Actions, supporting Dev, Staging, and Production isolation.

## Directory Structure

- `environments/`: Contains configuration for `dev`, `staging`, and `prod`.
- `modules/`: Reusable Terraform modules (`cloud-run`, `workload-identity`, etc.).
- `app/`: The application source code (Dockerfile).

## Prerequisites

1.  **GCP Projects**: You typically want separate projects for Dev and Prod (e.g., `my-app-dev`, `my-app-prod`).
2.  **GCS Buckets**: You need a bucket in each project to store Terraform state. Provision it using the bootstrap module:
    ```bash
    cd bootstrap
    terraform init
    terraform apply -var="project_id=PROJECT_ID" -var="bucket_name=BUCKET_NAME"
    ```
    *Note: The local `terraform.tfstate` created in this step can be discarded as the bucket is a one-time setup.*
3.  **APIs Enabled** (in each project):
    ```bash
    gcloud services enable run.googleapis.com \
                           artifactregistry.googleapis.com \
                           iamcredentials.googleapis.com \
                           secretmanager.googleapis.com \
                           monitoring.googleapis.com
    ```

## Setup Instructions

### 1. Configure Environments

1.  Navigate to `environments/dev` (or `prod`).
2.  Edit `terraform.tfvars`:
    ```hcl
    project_id        = "your-dev-project-id"
    alert_email       = "dev-team@example.com"
    ```
3.  Initialize Terraform (Manual):
    ```bash
    terraform init -backend-config="bucket=your-dev-tfstate-bucket"
    terraform apply
    ```
    *Note: This creates the WIF Pool and Provider needed for CI/CD.*

### 2. GitHub Secrets

You need to configure the following secrets in your GitHub Repository for the CI/CD pipeline to work:

**Dev Secrets:**
- `WIF_PROVIDER_DEV`: The output `workload_identity_provider` from Dev apply.
- `WIF_SA_DEV`: The output `service_account_email` from Dev apply.
- `TF_STATE_BUCKET_DEV`: The GCS bucket name for Dev state.

**Prod Secrets:**
- `WIF_PROVIDER_PROD`: The output `workload_identity_provider` from Prod apply.
- `WIF_SA_PROD`: The output `service_account_email` from Prod apply.
- `TF_STATE_BUCKET_PROD`: The GCS bucket name for Prod state.

**Variables:**
- `GCP_PROJECT_ID_DEV`
- `GCP_PROJECT_ID_PROD`

### 3. Deploy

- **Pull Request**: Runs `terraform plan` for both Dev and Prod environments to check for drift/errors.
- **Merge to Main**: Builds the Docker image, pushes it to Prod Artifact Registry, and deploys to Prod Cloud Run.
