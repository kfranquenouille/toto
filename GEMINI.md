# beit-cloudrun-template Development Guidelines

Auto-generated from all feature plans. Last updated: 2026-01-20

## Active Technologies
- HCL (Terraform >= 1.5), Dockerfile, YAML (GitHub Actions) + `hashicorp/google` provider (001-deploy-cloudrun-terraform)
- Artifact Registry (for Docker images), GCS (for Terraform State - existing/external) (001-deploy-cloudrun-terraform)
- Bash (Shell Script) + `gcloud` CLI (Google Cloud SDK) (003-auto-state-bucket)
- Google Cloud Storage (GCS) (003-auto-state-bucket)

- HCL (Terraform >= 1.5) + `hashicorp/google` provider (Latest), `hashicorp/google-beta` (for some Cloud Run/Monitoring features if needed) (002-multi-env-setup)

## Project Structure

```text
src/
tests/
```

## Commands

# Add commands for HCL (Terraform >= 1.5)

## Code Style

HCL (Terraform >= 1.5): Follow standard conventions

## Recent Changes
- 004-tf-bootstrap-bucket: Added HCL (Terraform >= 1.5) + `hashicorp/google` provider
- 003-auto-state-bucket: Added Bash (Shell Script) + `gcloud` CLI (Google Cloud SDK)
- 001-deploy-cloudrun-terraform: Added HCL (Terraform >= 1.5), Dockerfile, YAML (GitHub Actions) + `hashicorp/google` provider


<!-- MANUAL ADDITIONS START -->
<!-- MANUAL ADDITIONS END -->
