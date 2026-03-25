variable "project_id" {
  description = "The GCP Project ID"
  type        = string
}

variable "bucket_name" {
  description = "The globally unique name for the GCS bucket"
  type        = string
}

variable "region" {
  description = "The GCP region for the bucket"
  type        = string
  default     = "europe-west9"
}
