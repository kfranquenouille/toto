# Research & Technical Decisions: Automated State Bucket

**Feature**: `003-auto-state-bucket`
**Date**: 2026-01-20

## 1. Bucket Creation Tooling

### Decision
Use `gcloud storage buckets create` (the newer CLI) instead of `gsutil mb`.

### Rationale
- **Performance**: `gcloud storage` is faster and optimized for parallel transfers (though less relevant for creation, it's the modern standard).
- **Consistency**: Matches the rest of the GCP tooling used in the project.
- **Features**: Direct flags for `--uniform-bucket-level-access` and `--location`.

### Command Syntax
```bash
gcloud storage buckets create gs://$BUCKET_NAME \
  --project=$PROJECT_ID \
  --location=$REGION \
  --uniform-bucket-level-access
```

### Configuration
- **Versioning**: Enable via `gcloud storage buckets update gs://$BUCKET_NAME --versioning-enabled`. This is critical for Terraform state recovery.
- **Location**: Must match the `region` variable used in Terraform (or multi-region if preferred for high availability, but region is cheaper/simpler for templates).

## 2. Idempotency Strategy

### Decision
Check for bucket existence before creation.

### Rationale
Running `create` on an existing bucket returns an error. The script should be re-runnable without failure.

### Implementation
```bash
if gcloud storage buckets describe gs://$BUCKET_NAME >/dev/null 2>&1; then
  echo "Bucket exists."
else
  gcloud storage buckets create ...
fi
```
