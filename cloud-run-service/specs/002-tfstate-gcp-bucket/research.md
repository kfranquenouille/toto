# Research: GCP Bucket for Terraform State Storage

**Feature**: 002-tfstate-gcp-bucket
**Date**: February 26, 2026

## Decisions

### Decision 1: Backend Method
- **Chosen**: Local Terraform state for initial creation.
- **Rationale**: To break the "chicken-and-egg" problem where Terraform needs a bucket to store its state, but the bucket is created by Terraform. We will have a dedicated `backend` folder. You run `terraform init` and `apply` locally to create the bucket. The state of this bucket creation remains local (or we can migrate it to the bucket itself afterwards, but keeping it simple and local for just one bucket resource is often sufficient and readable).
- **Alternatives considered**: Bash script with `gcloud storage` (rejected as user requested Terraform specifically).

### Decision 2: Bucket Region
- **Chosen**: Same region as the Cloud Run service (e.g., `europe-west1`).
- **Rationale**: Minimizes latency during `terraform apply` operations when deploying the main infrastructure.
- **Alternatives considered**: Multi-region (EU/US) for higher availability (rejected for simplicity, though easily configurable via variables).

### Decision 3: Security & Data Protection
- **Chosen**: Uniform bucket-level access, public access prevention, and Object Versioning enabled.
- **Rationale**: Terraform state contains sensitive data (secrets, architecture details). Enforcing uniform IAM and preventing public access is mandatory. Versioning protects against accidental state corruption or deletion.

## Implementation Details

### Terraform Resource (Snippet)
```hcl
resource "google_storage_bucket" "tfstate" {
  name          = "${var.project_id}-tfstate"
  location      = var.region
  force_destroy = false

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }
}
```
