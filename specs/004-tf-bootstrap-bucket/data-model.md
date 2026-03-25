# Data Model: Terraform Bootstrap

**Feature**: `004-tf-bootstrap-bucket`

## Inputs (`bootstrap/variables.tf`)

| Name | Type | Description | Required | Default |
|------|------|-------------|----------|---------|
| `project_id` | `string` | GCP Project ID | Yes | - |
| `bucket_name` | `string` | Globally unique bucket name | Yes | - |
| `region` | `string` | GCP Region | No | `europe-west9` |

## Outputs (`bootstrap/outputs.tf`)

| Name | Description | Example |
|------|-------------|---------|
| `bucket_url` | The `gs://` URL of the created bucket | `gs://my-state-bucket` |

## Resources

- **Resource**: `google_storage_bucket`
- **Key Attributes**:
    - `name`: `var.bucket_name`
    - `location`: `var.region`
    - `versioning.enabled`: `true`
    - `uniform_bucket_level_access`: `true`
