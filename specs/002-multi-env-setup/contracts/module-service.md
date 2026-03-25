# Module Contract: Service (Cloud Run + Monitoring)

## Inputs (`variables.tf`)

| Name | Type | Description | Default | Required |
|------|------|-------------|---------|----------|
| `project_id` | `string` | The GCP project ID | - | Yes |
| `region` | `string` | GCP Region for resources | `europe-west9` | No |
| `service_name` | `string` | Name of the Cloud Run service | - | Yes |
| `env_name` | `string` | Environment name (dev, staging, prod) | - | Yes |
| `container_image` | `string` | Docker image to deploy | - | Yes |
| `env_vars` | `map(string)` | Environment variables for the container | `{}` | No |
| `secret_vars` | `map(string)` | Map of env_var_name => secret_manager_secret_id | `{}` | No |
| `alert_email` | `string` | Email address for alert notifications | - | Yes |
| `enable_alerting` | `bool` | Toggle creation of alert policies | `true` | No |

## Outputs (`outputs.tf`)

| Name | Type | Description |
|------|------|-------------|
| `service_url` | `string` | The URL of the deployed Cloud Run service |
| `service_account_email` | `string` | The email of the runtime Service Account |
| `workload_identity_provider` | `string` | The full identifier of the WIF provider |
| `artifact_registry_repo` | `string` | The ID of the created Artifact Registry repo |
