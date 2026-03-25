
variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
}

variable "region" {
  description = "The GCP region to deploy the Cloud Run service."
  type        = string
  default     = "europe-west1"
}

variable "service_name" {
  description = "The name of the Cloud Run service."
  type        = string
}

variable "image_path" {
  description = "The full path to the Docker image in GCR or Artifact Registry."
  type        = string
}

variable "container_port" {
  description = "The port the container listens on."
  type        = number
  default     = 8080
}

variable "cpu_limit" {
  description = "The CPU limit for the container (e.g., '1', '2')."
  type        = string
  default     = "1"
}

variable "memory_limit" {
  description = "The memory limit for the container (e.g., '512Mi', '1Gi')."
  type        = string
  default     = "512Mi"
}

variable "env_vars" {
  description = "A map of environment variables to pass to the container."
  type        = map(string)
  default     = {}
}

variable "allow_public_access" {
  description = "If true, allows unauthenticated access to the Cloud Run service."
  type        = bool
  default     = false
}

variable "vpc_connector_id" {
  description = "The full ID of the VPC Access connector (e.g., projects/PROJECT_ID/locations/LOCATION/connectors/CONNECTOR_NAME)."
  type        = string
  default     = null
}

variable "secrets" {
  description = "A list of secrets to map to environment variables."
  type = list(object({
    env_var     = string
    secret_name = string
    version     = string
  }))
  default = []
}

variable "enable_observability" {
  description = "If true, enables uptime checks and enhanced monitoring."
  type        = bool
  default     = false
}

variable "enable_alerting" {
  description = "If true, enables email alerts for service health."
  type        = bool
  default     = false
}

variable "alert_email" {
  description = "The email address to send health alerts to."
  type        = string
  default     = null
}
