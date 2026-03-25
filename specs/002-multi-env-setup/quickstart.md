# Multi-Environment Quickstart Guide

**Feature**: `002-multi-env-setup`

## Prerequisites
- **Terraform** >= 1.5 installed.
- **GCP Project** created for at least one environment (e.g., `my-project-dev`).
- **GCS Bucket** created manually for storing Terraform state (e.g., `my-terraform-state`).
- **GCP Credentials** with permissions to create IAM, Cloud Run, and AR resources.

## 1. Directory Structure Setup
Your repository is now organized as follows:
```text
/
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── backend.tf
│   │   └── terraform.tfvars
│   ├── staging/ ...
│   └── prod/ ...
├── modules/
│   └── service/ ...
```

## 2. Bootstrapping "Dev" Environment

1.  **Navigate to Dev folder**:
    ```bash
    cd environments/dev
    ```

2.  **Configure `terraform.tfvars`**:
    Create or edit the file:
    ```hcl
    project_id   = "your-dev-project-id"
    region       = "europe-west1"
    env_name     = "dev"
    service_name = "hello-world"
    alert_email  = "your-email@example.com"
    ```

3.  **Configure Backend**:
    Edit `backend.tf` to point to your GCS bucket:
    ```hcl
    terraform {
      backend "gcs" {
        bucket = "your-terraform-state-bucket"
        prefix = "terraform/state/dev" # Unique prefix per env
      }
    }
    ```

4.  **Initialize & Apply**:
    ```bash
    terraform init
    terraform apply
    ```

## 3. GitHub Actions Setup (Once per Repo)

1.  **Get WIF Provider**:
    Note the output `workload_identity_provider` from the `terraform apply` step.

2.  **Set GitHub Secrets**:
    Go to `Settings > Secrets and variables > Actions` and add:
    - `WIF_PROVIDER`: The full provider string (projects/123/.../providers/github...).
    - `WIF_SERVICE_ACCOUNT`: The email of the CI service account created by Terraform.

3.  **Push Code**:
    Any push to `main` will now deploy to `prod` (assuming prod is configured similarly).
    PRs will run `terraform plan` for all modified environments.
