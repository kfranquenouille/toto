# Quickstart: Terraform Cloud Run Module

**Feature**: 001-terraform-cloudrun-module
**Date**: February 24, 2026

## Deployment Example

```hcl
# backend.tf (using GCS as requested)
terraform {
  backend "gcs" {
    bucket = "my-project-tfstate"
    prefix = "services/my-app"
  }
}

# main.tf
module "cloud_run_service" {
  source  = "./modules/cloud-run"
  
  project_id   = "my-gcp-project"
  service_name = "my-app"
  image_path   = "europe-west1-docker.pkg.dev/my-gcp-project/repo/my-app:v1.0.0"
  
  env_vars = {
    DATABASE_URL = "postgres://..."
    LOG_LEVEL    = "info"
  }

  allow_public_access = true
}
```

## Commands

```bash
# Initialize with GCS backend
terraform init

# Plan and apply
terraform plan -out=tfplan
terraform apply tfplan
```
