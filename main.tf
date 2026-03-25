module "artifact_registry" {
  source        = "./modules/artifact-registry"
  project_id    = var.project_id
  region        = var.region
  repository_id = "app-repo"
}

module "workload_identity" {
  source            = "./modules/workload-identity"
  project_id        = var.project_id
  github_repository = var.github_repository
  sa_name           = "github-ci"
}

module "cloud_run" {
  source                = "./modules/cloud-run"
  project_id            = var.project_id
  region                = var.region
  service_name          = var.service_name
  image_url             = var.container_image
  allow_unauthenticated = true
}
