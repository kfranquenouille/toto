resource "google_artifact_registry_repository" "repo" {
  location      = var.region
  repository_id = var.repository_id
  description   = "Docker repository for ${var.repository_id}"
  format        = "DOCKER"
  project       = var.project_id
}
