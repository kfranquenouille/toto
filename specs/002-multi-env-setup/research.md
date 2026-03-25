# Research & Technical Decisions: Multi-Environment Production Setup

**Feature**: `002-multi-env-setup`
**Date**: 2026-01-20

## 1. Cloud Run Monitoring & Alerting

### Decision
Use **Log-Based Alerting** for container crashes and **Metric-Based Alerting** for High Error Rates (5xx).

### Rationale
- **Container Crashes**: Cloud Run does not have a direct "Crash Count" metric. Crashes (OOM, panic) are best detected via specific log messages (e.g., `textPayload =~ "Container terminated"`, `jsonPayload.message =~ "CrashLoopBackOff"`). Terraform `google_monitoring_alert_policy` with MQL or a Log-Based Metric is the standard solution.
- **High Error Rate**: `run.googleapis.com/request_count` with `response_code_class="5xx"` is a standard metric available out-of-the-box. It's more reliable than parsing logs for 500s.

### Alternatives Considered
- **Uptime Checks**: Good for "is it reachable from outside", but doesn't catch internal 500 errors or intermittent crashes efficiently. Will be added as a "nice to have" but not the primary crash detection.
- **Custom Metrics**: Writing code to push custom metrics on crash is unreliable (process is crashing!). Log-based is passive and robust.

## 2. Workload Identity Federation (WIF)

### Decision
Use `google_iam_workload_identity_pool` and `google_iam_workload_identity_pool_provider` resources to federate with GitHub Actions.

### Rationale
- **Security**: Eliminates the need for long-lived Service Account keys (`.json` files) in GitHub Secrets.
- **Standard**: Google's recommended authentication method for CI/CD.
- **Implementation**:
    1.  Create a Pool: `github-actions`
    2.  Create a Provider: `github-actions-provider` linked to `https://token.actions.githubusercontent.com`
    3.  Bind IAM Policy: `roles/iam.workloadIdentityUser` to the Service Account, constrained by `attribute.repository == "my-org/my-repo"`.

### Alternatives Considered
- **Service Account Keys**: Rejected. High security risk (leaked keys) and explicitly discouraged by the Constitution (Principle IV).

## 3. Terraform Directory Structure

### Decision
Use a **Directory-Based** structure (`environments/dev`, `environments/prod`) invoking a shared **Root Module** (`modules/service`).

### Rationale
- **Explicitness**: Each environment's configuration (`terraform.tfvars`, `backend.tf`) is clearly visible.
- **Isolation**: Prevents accidental "apply to prod" errors common with Workspace CLI switching.
- **Versioning**: Allows different environments to pin different module versions if strictly necessary (though we aim for consistency).

### Alternatives Considered
- **Workspaces**: Rejected per user choice. Too easy to make mistakes.
- **Terragrunt**: Rejected to keep dependencies simple (only Terraform + Bash) and strictly adhere to standard Terraform patterns as requested.
