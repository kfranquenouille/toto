# Data Model: GCP State Bucket

**Feature**: 002-tfstate-gcp-bucket
**Date**: February 26, 2026

## Input Variables (Schema)

| Variable | Description | Type | Default |
|----------|-------------|------|---------|
| `project_id` | GCP Project ID | `string` | *(Required)* |
| `region` | GCP Region for the bucket | `string` | `"europe-west1"` |
| `bucket_name` | Explicit bucket name (optional) | `string` | `""` (Defaults to `<project_id>-tfstate`) |

## Outputs

| Output | Description | Value |
|--------|-------------|-------|
| `bucket_name` | The name of the created GCS bucket | `google_storage_bucket.tfstate.name` |
| `bucket_url` | The URI of the bucket | `google_storage_bucket.tfstate.url` |

## Resources Created

- `google_storage_bucket` (The bucket itself, configured for tfstate)
