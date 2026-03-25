# Terraform Backend: GCS State Bucket

This directory contains the Terraform code to create a Google Cloud Storage bucket for storing Terraform remote states.

## Why this backend?

Terraform needs a place to store its state file. To avoid the "chicken-and-egg" problem (needing a bucket to store the state of the bucket creation), this module uses a **local state**. Once the bucket is created, all subsequent infrastructure modules will use it as a remote backend.

## Usage

1. **Configure variables**: Create a `terraform.tfvars` file:
   ```hcl
   project_id = "your-gcp-project-id"
   region     = "europe-west1"
   ```

2. **Initialize and Apply**:
   ```bash
   terraform init
   terraform apply
   ```

3. **Check Outputs**: After a successful apply, note the `bucket_name` output.

## Using the bucket as a Backend

In your other Terraform projects, add a `backend.tf` file like this:

```hcl
terraform {
  backend "gcs" {
    bucket = "[BUCKET_NAME_FROM_OUTPUT]"
    prefix = "terraform/state/[PROJECT_NAME]"
  }
}
```

## Security Features

- **Object Versioning**: Enabled to recover from accidental deletions.
- **Uniform Bucket Level Access**: Enabled for simplified IAM management.
- **Public Access Prevention**: Enforced to ensure the state remains private.
- **Force Destroy**: Disabled to prevent accidental deletion of all state history.
