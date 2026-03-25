variable "project_id" {
  description = "The GCP project ID where the tfstate bucket will be created."
  type        = string
}

variable "region" {
  description = "The GCP region for the tfstate bucket."
  type        = string
  default     = "europe-west1"
}

variable "bucket_name" {
  description = "The name of the GCS bucket. If empty, defaults to <project_id>-tfstate."
  type        = string
  default     = ""
}
