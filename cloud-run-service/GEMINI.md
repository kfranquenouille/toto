# Gemini CLI Agent Context

## Project: cloud-run-service
**Active Feature**: 005-cicd-gcp-pipeline

## Technology Stack (Identified from Plan)
- **CI/CD**: GitHub Actions
- **Containerization**: Docker
- **Infrastructure**: Terraform
- **Cloud Provider**: Google Cloud Platform (GCP)
- **Authentication**: Workload Identity Federation (WIF)

## Key Context
- Deployments to `dev` and `staging` are automated on merge to `main`.
- `prod` deployment requires manual approval.
- Terraform state is managed in GCS.
- Images are stored in GCP Artifact Registry.
