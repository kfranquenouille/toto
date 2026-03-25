resource "google_monitoring_notification_channel" "email" {
  display_name = "Email Notification Channel (${var.env_name})"
  type         = "email"
  project      = var.project_id
  labels = {
    email_address = var.alert_email
  }
}

resource "google_monitoring_alert_policy" "high_error_rate" {
  display_name = "Cloud Run High 5xx Error Rate (${var.service_name})"
  project      = var.project_id
  combiner     = "OR"
  conditions {
    display_name = "5xx Error Rate > 10%"
    condition_threshold {
      filter     = "resource.type = \"cloud_run_revision\" AND resource.labels.service_name = \"${var.service_name}\" AND metric.type = \"run.googleapis.com/request_count\" AND metric.labels.response_code_class = \"5xx\""
      duration   = "300s"
      comparison = "COMPARISON_GT"
      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_RATE"
      }
      threshold_value = 0.1
    }
  }
  notification_channels = [google_monitoring_notification_channel.email.name]
}

resource "google_monitoring_alert_policy" "container_crash" {
  display_name = "Cloud Run Container Crash (${var.service_name})"
  project      = var.project_id
  combiner     = "OR"
  conditions {
    display_name = "Container Terminated Log"
    condition_matched_log {
      filter = "resource.type=\"cloud_run_revision\" AND resource.labels.service_name=\" ${var.service_name}\" AND textPayload =~ \"Container terminated\""
    }
  }
  notification_channels = [google_monitoring_notification_channel.email.name]
  alert_strategy {
    notification_rate_limit {
      period = "300s"
    }
  }
}
