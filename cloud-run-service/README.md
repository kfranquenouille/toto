# Cloud Run Service Template

This project provides a complete infrastructure and CI/CD setup for a Cloud Run service on GCP.

## Project Structure

- `apps/`: Source code for the application(s).
- `backend/`: Common Terraform infrastructure (remote state bucket, etc.).
- `envs/`: Environment-specific Terraform configurations (`dev`, `staging`, `prod`).
- `modules/`: Reusable Terraform modules.
- `specs/`: Design and specification documents for new features.

## CI/CD Pipeline

This project uses GitHub Actions for Continuous Integration and Continuous Deployment.

### Workflows

- **Application CI/CD**: Builds and pushes the Docker image for the `hello-world` app to GCP Artifact Registry.
- **Infrastructure CI/CD**: Plans and applies Terraform changes across `dev`, `staging`, and `prod` environments.

### Deployment Strategy

1.  **Pull Requests**: Trigger a `terraform plan` for all environments to visualize changes.
2.  **Merge to main**: 
    - Automatically builds and pushes a new Docker image.
    - Automatically deploys infrastructure to `dev` and `staging`.
    - Requires **manual approval** in GitHub Actions for deployment to `prod`.

### Setup

Refer to [specs/005-cicd-gcp-pipeline/quickstart.md](specs/005-cicd-gcp-pipeline/quickstart.md) for detailed setup instructions, including required GitHub Secrets and GCP configuration.

TESTKFR