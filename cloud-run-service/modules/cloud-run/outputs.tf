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

output "alert_policy_name" {
  description = "The name of the created alert policy."
  value       = length(google_monitoring_alert_policy.service_health) > 0 ? google_monitoring_alert_policy.service_health[0].name : null
}

output "uptime_check_id" {
  description = "The ID of the created uptime check."
  value       = length(google_monitoring_uptime_check_config.https) > 0 ? google_monitoring_uptime_check_config.https[0].uptime_check_id : null
}
