provider "google" {
  project = var.project_id
  region  = var.region
}

module "cloud_run_app" {
  source = "../../modules/cloud-run"

  project_id   = var.project_id
  service_name = var.service_name
  region       = var.region
  image_path   = var.image_path

  allow_public_access = var.allow_public_access
  cpu_limit           = var.cpu_limit
  memory_limit        = var.memory_limit
  container_port      = var.container_port
  vpc_connector_id    = var.vpc_connector_id

  # Paramètres optionnels
  env_vars             = var.env_vars
  secrets              = var.secrets
  enable_observability = var.enable_observability
  enable_alerting      = var.enable_alerting
  alert_email          = var.alert_email
}

output "service_url" {
  description = "The URL of the Cloud Run service deployed by the module."
  value       = module.cloud_run_app.service_url
}
