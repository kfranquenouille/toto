# Quickstart: Bootstrapping Terraform State

**Feature**: `003-auto-state-bucket`

## Prerequisite
- **GCloud CLI** authenticated with `storage.buckets.create` permissions.
- **Active Project** set or ID known.

## Usage

1.  **Make the script executable** (if not already):
    ```bash
    chmod +x scripts/bootstrap-state.sh
    ```

2.  **Run the script**:
    ```bash
    ./scripts/bootstrap-state.sh <PROJECT_ID> <BUCKET_NAME> [REGION]
    ```

    *Example:*
    ```bash
    ./scripts/bootstrap-state.sh beit-dev-123 beit-tfstate-dev europe-west9
    ```

3.  **Verify**:
    The script will output:
    ```text
    Checking if bucket gs://beit-tfstate-dev exists...
    Bucket gs://beit-tfstate-dev created successfully.
    Versioning enabled.
    ```

4.  **Configure Terraform**:
    Update your `backend.tf` or run `terraform init` with the backend config:
    ```bash
    terraform init -backend-config="bucket=beit-tfstate-dev"
    ```
