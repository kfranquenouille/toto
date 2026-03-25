output "provider_name" {
  description = "The full canonical name of the WIF provider"
  value       = google_iam_workload_identity_pool_provider.github_provider.name
}

output "service_account_email" {
  description = "The email of the created Service Account"
  value       = google_service_account.github_sa.email
}
