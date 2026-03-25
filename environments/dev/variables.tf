variable "project_id" {
  description = "The GCP project ID for the development environment."
  type        = string
}

variable "region" {
  description = "The GCP region for the development environment."
  type        = string
}

variable "service_name" {
  description = "The name of the Cloud Run service for the development environment."
  type        = string
}

variable "github_repository" {
  description = "The GitHub repository (Owner/Repo) for Workload Identity Federation in the development environment."
  type        = string
}

variable "container_image" {
  description = "The container image to deploy for the development environment. Defaults to a placeholder if not set."
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}

variable "alert_email" {
  description = "The email address to send monitoring alerts to for the development environment."
  type        = string
}

