variable "project_id" {
  description = "The GCP Project ID"
  type        = string
}

variable "region" {
  description = "The GCP Region for resources"
  type        = string
  default     = "europe-west9"
}

variable "service_name" {
  description = "The name of the Cloud Run service"
  type        = string
  default     = "hello-world"
}

variable "github_repository" {
  description = "The GitHub repository (Owner/Repo) for Workload Identity Federation"
  type        = string
}

variable "container_image" {
  description = "The container image to deploy (provided by CI/CD). Defaults to a placeholder if not set."
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}
