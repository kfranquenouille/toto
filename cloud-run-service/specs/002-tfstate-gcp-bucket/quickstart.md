# Quickstart: Terraform Backend

**Feature**: 002-tfstate-gcp-bucket
**Date**: February 26, 2026

## How to use the backend module

1. Navigate to the backend directory:
```bash
cd backend
```

2. Create a `terraform.tfvars` file (or provide variables via CLI):
```hcl
project_id = "my-gcp-project-id"
region     = "europe-west1"
```

3. Initialize and apply:
```bash
terraform init
terraform plan
terraform apply
```

4. Once the bucket is created, note its name from the outputs (e.g., `my-gcp-project-id-tfstate`).

5. You can now use this bucket in your main infrastructure `backend.tf`:
```hcl
terraform {
  backend "gcs" {
    bucket = "my-gcp-project-id-tfstate"
    prefix = "terraform/state/main"
  }
}
```
