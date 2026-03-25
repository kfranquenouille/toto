# Research: Cloud Run Observability & Secrets

**Feature**: 003-cloudrun-observability-secrets
**Date**: February 26, 2026

## Decisions

### Decision 1: Secret Mapping Implementation
- **Chosen**: Dynamic blocks for `secret_env_vars` in Cloud Run service.
- **Rationale**: Provides maximum readability and allows users to pass a simple map of environment variable names to Secret Manager secret IDs.
- **Alternatives considered**: Mounting as volumes (rejected per user preference for environment variables).

### Decision 2: Observability Architecture
- **Chosen**: Native GCP Uptime Checks and Alert Policies.
- **Rationale**: Integrates perfectly with Cloud Run and provides a low-cost, high-reliability monitoring solution. Using Terraform resources for these ensures they follow the same lifecycle as the service.
- **Alternatives considered**: Third-party monitoring (rejected for complexity and cost).

### Decision 3: IAM Permissions
- **Chosen**: Conditional IAM Member for Secret Access.
- **Rationale**: Only grant `roles/secretmanager.secretAccessor` to the service account for the specific secrets mapped, adhering to the principle of least privilege defined in the constitution.

## Implementation Details

### Secret Access Permission (Snippet)
```hcl
resource "google_secret_manager_secret_iam_member" "accessor" {
  for_each  = var.secrets
  project   = var.project_id
  secret_id = each.value.secret_name
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.default.email}"
}
```

### Alerting Notification Channel (Snippet)
```hcl
resource "google_monitoring_notification_channel" "email" {
  count        = var.enable_alerting ? 1 : 0
  display_name = "Cloud Run Alert Channel - ${var.service_name}"
  type         = "email"
  labels = {
    email_address = var.alert_email
  }
}
```
