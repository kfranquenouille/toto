# Quickstart Guide: Cloud Run Template

**Feature**: `001-deploy-cloudrun-terraform`

## Prerequisites
1.  **GCP Project**: You need an active Google Cloud Project with billing enabled.
2.  **APIs Enabled**: Run `gcloud services enable run.googleapis.com artifactregistry.googleapis.com iamcredentials.googleapis.com`.
3.  **Terraform**: Installed locally (v1.5+).
4.  **GCloud CLI**: Authenticated (`gcloud auth login`, `gcloud auth application-default login`).

## 1. Local Infrastructure Setup

1.  **Initialize Terraform**:
    ```bash
    terraform init
    ```

2.  **Create `terraform.tfvars`**:
    ```hcl
    project_id        = "your-project-id"
    region            = "europe-west9"
    github_repository = "your-github-user/your-repo-name"
    ```

3.  **Apply Infrastructure**:
    ```bash
    terraform apply
    ```
    *This will create the Artifact Registry, Cloud Run service (placeholder), and Workload Identity Pool.*

## 2. GitHub Actions Configuration

1.  **Get Output Values**:
    After the `apply`, note the outputs:
    - `wif_provider_name` (e.g., `projects/123/.../providers/github-provider`)
    - `service_account_email` (e.g., `github-actions@...`)

2.  **Set GitHub Secrets**:
    In your repo Settings > Secrets > Actions, add:
    - `WIF_PROVIDER`: The value from above.
    - `WIF_SERVICE_ACCOUNT`: The email from above.

3.  **Push to Main**:
    Commit your code and push to the `main` branch.
    The GitHub Action will:
    1.  Build the "Hello World" Docker image.
    2.  Push it to your new Artifact Registry.
    3.  Deploy the new image to Cloud Run.

## 3. Verify Deployment

1.  Go to the Cloud Run console or check the GitHub Actions logs.
2.  Click the **Service URL**.
3.  You should see the "Hello World" page.
