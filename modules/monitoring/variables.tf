variable "project_id" {
  description = "The GCP project ID where monitoring resources will be created."
  type        = string
}

variable "service_name" {
  description = "The name of the service to be monitored (e.g., Cloud Run service name)."
  type        = string
}

variable "env_name" {
  description = "The name of the environment (e.g., dev, prod) for tagging monitoring resources."
  type        = string
}

variable "alert_email" {
  description = "The email address to send monitoring alerts to."
  type        = string
}

