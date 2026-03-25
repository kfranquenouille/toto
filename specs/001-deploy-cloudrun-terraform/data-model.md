# Infrastructure Data Model & Resource Graph

**Feature**: `001-deploy-cloudrun-terraform`

## Resource Graph (Terraform)

```mermaid
graph TD
    subgraph "Google Cloud Platform"
        subgraph "Project"
            SA[Service Account] -->|Identity For| CR[Cloud Run Service]
            
            WIF[Workload Identity Pool] -->|Authenticates| GA[GitHub Actions]
            GA -->|Impersonates| SA_CI[CI/CD Service Account]
            
            SA_CI -->|Pushes Image| AR[Artifact Registry]
            SA_CI -->|Deploys| CR
            
            AR -->|Source Image| CR
        end
        
        subgraph "External"
            User[End User] -->|HTTPS Request| CR
        end
    end
```

## Entities & Configuration

### 1. Terraform Input Variables (`variables.tf`)
| Attribute | Type | Description | Default |
|-----------|------|-------------|---------|
| `project_id` | `string` | The GCP Project ID | **Required** |
| `region` | `string` | GCP Region | `europe-west9` |
| `service_name` | `string` | Cloud Run Service Name | `hello-world` |
| `github_repository` | `string` | GitHub `Owner/Repo` for WIF | **Required** |

### 2. Module: Artifact Registry
| Resource | Type | Purpose |
|----------|------|---------|
| `google_artifact_registry_repository` | Docker | Stores the container images. |

### 3. Module: Cloud Run
| Resource | Type | Purpose |
|----------|------|---------|
| `google_cloud_run_v2_service` | Service | Runs the container. |
| `google_cloud_run_service_iam_member` | IAM | Controls access (e.g., `allUsers` for public). |

### 4. Module: Workload Identity
| Resource | Type | Purpose |
|----------|------|---------|
| `google_iam_workload_identity_pool` | Auth | The pool for GitHub. |
| `google_iam_workload_identity_pool_provider` | Auth | The OIDC provider config. |
| `google_service_account` | Identity | The SA used by GitHub Actions. |
