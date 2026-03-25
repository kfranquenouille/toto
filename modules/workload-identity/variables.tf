variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "github_repository" {
  description = "GitHub Owner/Repo"
  type        = string
}

variable "sa_name" {
  description = "Name of CI/CD Service Account"
  type        = string
  default     = "github-ci"
}
