output "service_url" {
  description = "The URL of the deployed Cloud Run service"
  value       = module.cloud_run.service_url
}

output "artifact_registry_repo" {
  description = "The URL of the Artifact Registry repository"
  value       = module.artifact_registry.repository_url
}

output "workload_identity_provider" {
  description = "The full name of the Workload Identity Provider"
  value       = module.workload_identity.provider_name
}

output "service_account_email" {
  description = "The email of the Service Account used by GitHub Actions"
  value       = module.workload_identity.service_account_email
}
