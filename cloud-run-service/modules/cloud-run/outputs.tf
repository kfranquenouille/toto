output "service_id" {
  description = "The identifier for the Cloud Run service."
  value       = google_cloud_run_v2_service.default.id
}

output "service_url" {
  description = "The URL of the Cloud Run service."
  value       = google_cloud_run_v2_service.default.uri
}

output "service_account_email" {
  description = "The email of the service account used by the Cloud Run service."
  value       = google_service_account.default.email
}
