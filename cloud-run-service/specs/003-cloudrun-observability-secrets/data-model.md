# Data Model: Cloud Run Observability & Secrets

**Feature**: 003-cloudrun-observability-secrets
**Date**: February 26, 2026

## Input Variables (Schema)

| Variable | Description | Type | Default |
|----------|-------------|------|---------|
| `secrets` | List of secrets to map to env vars | `list(object({ env_var = string, secret_name = string, version = string }))` | `[]` |
| `enable_observability` | Toggle for Uptime Checks and Monitoring | `bool` | `false` |
| `enable_alerting` | Toggle for Email Alerts | `bool` | `false` |
| `alert_email` | Destination email for alerts | `string` | `null` |

## Outputs

| Output | Description | Value |
|--------|-------------|-------|
| `alert_policy_name` | Name of the created alert policy | `google_monitoring_alert_policy.service_health[0].name` |
| `uptime_check_id` | ID of the GCS uptime check | `google_monitoring_uptime_check_config.https[0].uptime_check_id` |

## Resources Created

- `google_secret_manager_secret_iam_member` (Per secret mapped)
- `google_monitoring_uptime_check_config` (Conditional)
- `google_monitoring_alert_policy` (Conditional)
- `google_monitoring_notification_channel` (Conditional)
