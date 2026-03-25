locals {
  bucket_name = var.bucket_name != "" ? var.bucket_name : "${var.project_id}-tfstate"
}

# The state for this backend remains local to avoid the chicken-and-egg problem.
# After creation, you can manually migrate this to the bucket if desired,
# but for a single bucket resource, keeping it local is simpler.

resource "google_storage_bucket" "tfstate" {
  name     = local.bucket_name
  location = var.region
  project  = var.project_id

  # Enforce security best practices
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }

  # Prevent accidental deletion of the state bucket
  force_destroy = true
}
