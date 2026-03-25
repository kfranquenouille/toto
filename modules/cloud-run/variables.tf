variable "project_id" {
  description = "The GCP project ID where the Cloud Run service will be deployed."
  type        = string
}

variable "region" {
  description = "The GCP region where the Cloud Run service will be deployed."
  type        = string
}

variable "service_name" {
  description = "The name of the Cloud Run service."
  type        = string
}

variable "image_url" {
  description = "The URL of the container image to deploy (e.g., gcr.io/project-id/image-name:tag)."
  type        = string
}

variable "allow_unauthenticated" {
  description = "Whether to allow unauthenticated invocations of the Cloud Run service. Set to true to make the service publicly accessible."
  type        = bool
  default     = true
}

variable "env_vars" {
  description = "A map of environment variables to set on the Cloud Run service. Key is the environment variable name, value is its value."
  type        = map(string)
  default     = {}
}

variable "secret_vars" {
  description = "A map of environment variables that get their values from GCP Secret Manager. Key is the environment variable name, value is the Secret Manager secret ID (e.g., 'my-secret-name')."
  type        = map(string)
  default     = {} # Key: env var name, Value: secret ID
}