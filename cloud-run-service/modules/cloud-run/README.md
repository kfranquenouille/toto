# Cloud Run Terraform Module

This module deploys a Dockerized application to Google Cloud Run (V2) with support for resource limits, environment variables, public/private access, and optional VPC connectivity.

## Features

- **Cloud Run V2**: Uses the latest Cloud Run API.
- **Dedicated Service Account**: Creates a unique service account for each deployment.
- **Resource Management**: Configurable CPU and Memory limits.
- **Security**: Private by default, with an optional toggle for public access.
- **VPC Support**: Optional integration with VPC Access connectors for internal networking.

## Usage

```hcl
module "my_app" {
  source       = "./modules/cloud-run"
  project_id   = "my-project-id"
  service_name = "my-service"
  image_path   = "europe-west1-docker.pkg.dev/my-project-id/repo/image:latest"

  cpu_limit    = "1"
  memory_limit = "512Mi"

  env_vars = {
    PORT = "8080"
    MODE = "production"
  }

  allow_public_access = true
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| project_id | The GCP project ID. | `string` | n/a | yes |
| region | GCP region for deployment. | `string` | `"europe-west1"` | no |
| service_name | Name of the service. | `string` | n/a | yes |
| image_path | Full Docker image path. | `string` | n/a | yes |
| container_port | Port for the container. | `number` | `8080` | no |
| cpu_limit | CPU limit (e.g. '1'). | `string` | `"1"` | no |
| memory_limit | Memory limit (e.g. '512Mi'). | `string` | `"512Mi"` | no |
| env_vars | Map of env variables. | `map(string)` | `{}` | no |
| allow_public_access | Enable public access. | `bool` | `false` | no |
| vpc_connector_id | ID of VPC Connector. | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| service_id | Full identifier of the service. |
| service_url | URI of the service. |
| service_account_email | Email of the dedicated service account. |
