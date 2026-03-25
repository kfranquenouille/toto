# Data Model: Terraform Cloud Run Module

**Feature**: 001-terraform-cloudrun-module
**Date**: February 24, 2026

## Input Variables (Schema)

| Variable | Description | Type | Default |
|----------|-------------|------|---------|
| `project_id` | GCP Project ID | `string` | *(Required)* |
| `region` | GCP Region | `string` | `"europe-west1"` |
| `service_name` | Name of the Cloud Run service | `string` | *(Required)* |
| `image_path` | Full Docker image path (GCR/AR) | `string` | *(Required)* |
| `container_port` | Port exposed by the container | `number` | `8080` |
| `cpu_limit` | CPU allocation (e.g., "1", "2") | `string` | `"1"` |
| `memory_limit` | Memory allocation (e.g., "512Mi", "1Gi") | `string` | `"512Mi"` |
| `env_vars` | Map of environment variables | `map(string)` | `{}` |
| `allow_public_access` | Toggle for `allUsers` IAM member | `bool` | `false` |
| `vpc_connector_id` | Full path to VPC Connector | `string` | `null` |
| `state_bucket_name` | GCS Bucket for tfstate | `string` | *(Optional, can be passed in backend config)* |

## Outputs

| Output | Description | Value |
|--------|-------------|-------|
| `service_id` | Full identifier of the created service | `google_cloud_run_v2_service.default.id` |
| `service_url` | Public/Internal URI of the service | `google_cloud_run_v2_service.default.uri` |
| `service_account_email` | Service account used by the instance | `google_service_account.default.email` |

## Resources Created

- `google_cloud_run_v2_service`
- `google_service_account` (Dedicated service account per service)
- `google_cloud_run_v2_service_iam_member` (Conditionally created for `allUsers`)
- `google_project_iam_member` (Service account permissions)
