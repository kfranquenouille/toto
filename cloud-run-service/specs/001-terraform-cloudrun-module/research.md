# Research: Terraform Cloud Run Module with GCS Backend

**Feature**: 001-terraform-cloudrun-module
**Date**: February 24, 2026

## Decisions

### Decision 1: Terraform Backend Configuration
- **Chosen**: Google Cloud Storage (GCS) for remote state management.
- **Rationale**: Centralized state management is essential for collaboration and CI/CD pipelines. GCS provides state locking and versioning, preventing race conditions and allowing state recovery.
- **Alternatives considered**: Local state (rejected for lack of collaboration support), S3 backend (rejected as this is a GCP-native project).

### Decision 2: Cloud Run API Version
- **Chosen**: Cloud Run V2 (google_cloud_run_v2_service).
- **Rationale**: V2 is the recommended API for new deployments, offering better performance, multi-container support (sidecars), and improved resource management compared to V1.
- **Alternatives considered**: Cloud Run V1 (rejected as V2 is now stable and preferred for modern architectures).

### Decision 3: IAM & Access Control
- **Chosen**: Restricted access by default (no `allUsers`).
- **Rationale**: Aligns with the "Security by Default" principle of the project constitution. Access must be explicitly granted via IAM member resources.
- **Alternatives considered**: Public access by default (rejected for security reasons).

### Decision 4: VPC Connectivity
- **Chosen**: Optional VPC Connector support.
- **Rationale**: Necessary for services needing access to internal resources (Cloud SQL, Internal Load Balancers) while keeping the module simple for standalone applications.
- **Alternatives considered**: Mandatory VPC (rejected as not all apps need it).

## Implementation Details

### GCS Backend Configuration
```hcl
terraform {
  backend "gcs" {
    bucket  = "var.state_bucket_name"
    prefix  = "terraform/state/cloud-run-service"
  }
}
```
*Note: The bucket name will be passed as a variable or configured in a backend configuration file.*

### Cloud Run V2 Resource (Snippet)
```hcl
resource "google_cloud_run_v2_service" "default" {
  name     = var.service_name
  location = var.region
  ingress  = var.allow_public_access ? "INGRESS_TRAFFIC_ALL" : "INGRESS_TRAFFIC_INTERNAL_ONLY"

  template {
    containers {
      image = var.image_path
      ports {
        container_port = var.container_port
      }
      resources {
        limits = {
          cpu    = var.cpu_limit
          memory = var.memory_limit
        }
      }
      dynamic "env" {
        for_each = var.env_vars
        content {
          name  = env.key
          value = env.value
        }
      }
    }
  }
}
```
