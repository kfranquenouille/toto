# Dedicated Service Account for the Cloud Run service
resource "google_service_account" "default" {
  account_id   = "${var.service_name}-sa"
  display_name = "Service Account for Cloud Run ${var.service_name}"
  project      = var.project_id
}

# Grant access to Secret Manager secrets
resource "google_secret_manager_secret_iam_member" "secret_accessor" {
  for_each  = { for s in var.secrets : s.env_var => s }
  project   = var.project_id
  secret_id = each.value.secret_name
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.default.email}"
}

# Monitoring Notification Channel for Alerting
resource "google_monitoring_notification_channel" "email" {
  count        = var.enable_alerting ? 1 : 0
  project      = var.project_id
  display_name = "Cloud Run Alert Channel - ${var.service_name}"
  type         = "email"
  labels = {
    email_address = var.alert_email
  }
}

# Uptime Check for the service
resource "google_monitoring_uptime_check_config" "https" {
  count        = var.enable_observability ? 1 : 0
  project      = var.project_id
  display_name = "${var.service_name}-uptime-check"
  timeout      = "10s"
  period       = "60s"

  http_check {
    path         = "/"
    port         = 443
    use_ssl      = true
    validate_ssl = true
  }

  monitored_resource {
    type = "uptime_url"
    labels = {
      project_id = var.project_id
      host       = replace(google_cloud_run_v2_service.default.uri, "https://", "")
    }
  }
}

# Alert Policy for Uptime Checks
resource "google_monitoring_alert_policy" "service_health" {
  count        = var.enable_alerting ? 1 : 0
  project      = var.project_id
  display_name = "Cloud Run Availability Alert - ${var.service_name}"
  combiner     = "OR"
  conditions {
    display_name = "Uptime check failing for ${var.service_name}"
    condition_threshold {
      filter          = "resource.type = \"uptime_url\" AND metric.type = \"monitoring.googleapis.com/uptime_check/check_passed\" AND metric.labels.check_id = \"${google_monitoring_uptime_check_config.https[0].uptime_check_id}\""
      duration        = "60s"
      comparison      = "COMPARISON_LT"
      threshold_value = 0.75
      aggregations {
        alignment_period     = "1200s"
        per_series_aligner   = "ALIGN_FRACTION_TRUE"
        cross_series_reducer = "REDUCE_MEAN"
        group_by_fields      = ["resource.label.project_id", "resource.label.host"]
      }
    }
  }

  notification_channels = [google_monitoring_notification_channel.email[0].name]

  # Ensure alerting is only active if the uptime check exists
  depends_on = [google_monitoring_uptime_check_config.https]
}

resource "google_cloud_run_v2_service" "default" {
  name                = var.service_name
  location            = var.region
  project             = var.project_id
  deletion_protection = false

  template {
    service_account = google_service_account.default.email
    containers {
      image = var.image_path
      ports {
        container_port = var.container_port
      }
      resources {
        limits = {
          cpu    = var.cpu_limit
          memory = var.memory_limit
        }
      }
      dynamic "env" {
        for_each = var.env_vars
        content {
          name  = env.key
          value = env.value
        }
      }
      dynamic "env" {
        for_each = var.secrets
        content {
          name = env.value.env_var
          value_source {
            secret_key_ref {
              secret  = env.value.secret_name
              version = env.value.version
            }
          }
        }
      }
    }

    dynamic "vpc_access" {
      for_each = var.vpc_connector_id != null ? [1] : []
      content {
        connector = var.vpc_connector_id
        egress    = "ALL_TRAFFIC"
      }
    }
  }
}

resource "google_cloud_run_v2_service_iam_member" "public_access" {
  count    = var.allow_public_access ? 1 : 0
  project  = var.project_id
  location = var.region
  name     = google_cloud_run_v2_service.default.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}
