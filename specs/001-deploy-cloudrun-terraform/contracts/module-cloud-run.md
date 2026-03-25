# Module Contract: Cloud Run

## Inputs
| Name | Type | Description | Required |
|------|------|-------------|----------|
| `project_id` | `string` | GCP Project ID | Yes |
| `region` | `string` | GCP Region | Yes |
| `service_name` | `string` | Name of the service | Yes |
| `image_url` | `string` | Full path to Docker image | Yes |
| `allow_unauthenticated` | `bool` | Allow public access | No (Default: true) |

## Outputs
| Name | Description |
|------|-------------|
| `service_url` | The URL of the deployed service |
| `service_name` | The name of the deployed service |
