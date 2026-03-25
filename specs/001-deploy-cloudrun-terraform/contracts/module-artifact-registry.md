# Module Contract: Artifact Registry

## Inputs
| Name | Type | Description | Required |
|------|------|-------------|----------|
| `project_id` | `string` | GCP Project ID | Yes |
| `region` | `string` | GCP Region | Yes |
| `repository_id` | `string` | Name of the repo | No (Default: "app-repo") |

## Outputs
| Name | Description |
|------|-------------|
| `repository_url` | The base URL of the repository (e.g., region-docker.pkg.dev/proj/repo) |
