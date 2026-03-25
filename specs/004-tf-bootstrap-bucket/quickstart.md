# Quickstart: Terraform Bootstrap

**Feature**: `004-tf-bootstrap-bucket`

## Prerequisites
- **Terraform** >= 1.5
- **GCloud CLI** authenticated

## Setup

1.  **Navigate to bootstrap**:
    ```bash
    cd bootstrap
    ```

2.  **Initialize**:
    ```bash
    terraform init
    ```

3.  **Apply**:
    ```bash
    terraform apply -var="project_id=my-project" -var="bucket_name=my-tf-state"
    ```

4.  **Result**:
    - Bucket is created.
    - Local `terraform.tfstate` is created (can be ignored or deleted if necessary, but keeping it allows updates).

## Recovering from Lost State
If `terraform.tfstate` is deleted but the bucket exists:
1.  Run `terraform import google_storage_bucket.default my-tf-state`
2.  Terraform will now manage the existing bucket again.
