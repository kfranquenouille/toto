# Module Contract: Workload Identity

## Inputs
| Name | Type | Description | Required |
|------|------|-------------|----------|
| `project_id` | `string` | GCP Project ID | Yes |
| `github_repository` | `string` | "Owner/Repo" | Yes |
| `sa_name` | `string` | Name of CI/CD Service Account | No (Default: "github-ci") |

## Outputs
| Name | Description |
|------|-------------|
| `provider_name` | The full canonical name of the WIF provider |
| `service_account_email` | The email of the created Service Account |
