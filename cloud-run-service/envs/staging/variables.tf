variable "project_id" {
  description = "The GCP project ID."
  type        = string
}

variable "region" {
  description = "The GCP region."
  type        = string
  default     = "europe-west1"
}

variable "service_name" {
  description = "The name of the test service."
  type        = string
  default     = "hello-cloud-run-staging"
}

variable "image_path" {
  description = "The Docker image path."
  type        = string
  default     = "gcr.io/cloudrun/hello"
}

variable "allow_public_access" {
  description = "Whether to allow public access."
  type        = bool
  default     = false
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

variable "container_port" {
  description = "The port the container listens on."
  type        = number
  default     = 8080
}

variable "vpc_connector_id" {
  description = "The full ID of the VPC Access connector."
  type        = string
  default     = null
}

variable "env_vars" {
  description = "A map of environment variables to pass to the container."
  type        = map(string)
  default     = {}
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
