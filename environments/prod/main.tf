module "artifact_registry" {
  source        = "../../modules/artifact-registry"
  project_id    = var.project_id
  region        = var.region
  repository_id = "app-repo-prod"
}

module "workload_identity" {
  source            = "../../modules/workload-identity"
  project_id        = var.project_id
  github_repository = var.github_repository
  sa_name           = "github-ci-prod"
}

module "cloud_run" {
  source                = "../../modules/cloud-run"
  project_id            = var.project_id
  region                = var.region
  service_name          = "${var.service_name}-prod"
  image_url             = var.container_image
  allow_unauthenticated = true
  env_vars = {
    ENV = "production"
  }
}

module "monitoring" {
  source       = "../../modules/monitoring"
  project_id   = var.project_id
  service_name = module.cloud_run.service_name
  env_name     = "prod"
  alert_email  = var.alert_email
}
