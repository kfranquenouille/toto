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
  default     = "hello-cloud-run-dev"
}

variable "image_path" {
  description = "The Docker image path."
  type        = string
  default     = "gcr.io/cloudrun/hello"
}

variable "allow_public_access" {
  description = "Whether to allow public access."
  type        = bool
  default     = true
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
