# Infrastructure Data Model & Resource Graph

**Feature**: `002-multi-env-setup`

## Resource Graph (Terraform)

This graph illustrates the relationships between the Terraform resources created for each environment.

```mermaid
graph TD
    subgraph "Google Cloud Platform"
        subgraph "Project (Per Environment)"
            SA[Service Account] -->|Identity For| CR[Cloud Run Service]
            
            WIF[Workload Identity Pool] -->|Authenticates| GA[GitHub Actions]
            GA -->|Impersonates| SA_CI[CI/CD Service Account]
            SA_CI -->|Deploys| CR
            
            AR[Artifact Registry] -->|Stores Images| CR
            
            SM[Secret Manager] -->|Mounts Secret| CR
            SA -->|Accesses| SM
            
            Log[Cloud Logging] -->|Ingests| CR
            Mon[Cloud Monitoring] -->|Watches| CR
            
            Alert[Alert Policy] -->|Triggers| Channel[Notification Channel (Email)]
            Mon -->|Feeds Data| Alert
        end
        
        subgraph "GCS (Shared or Per-Env)"
            State[Terraform State Bucket]
        end
    end
    
    Backend[Terraform Backend Config] -->|Stores State| State
```

## Entities & Configuration

### 1. Environment Configuration (`terraform.tfvars`)
| Attribute | Type | Description | Example |
|-----------|------|-------------|---------|
| `project_id` | `string` | GCP Project ID | `beit-dev-123` |
| `region` | `string` | Deployment Region | `europe-west9` |
| `env_name` | `string` | Environment Label | `dev` |
| `service_name` | `string` | Cloud Run Service Name | `beit-api` |
| `alert_email` | `string` | Email for Alerts | `ops@beit.io` |

### 2. Service Account Permissions (Least Privilege)
| Role | Purpose |
|------|---------|
| `roles/run.invoker` | (Public) Allows public access (if enabled) |
| `roles/secretmanager.secretAccessor` | Runtime access to secrets |
| `roles/logging.logWriter` | Writing app logs |
| `roles/monitoring.metricWriter` | Writing custom metrics |
| `roles/artifactregistry.reader` | Pulling Docker images |

### 3. CI/CD Identity (Workload Identity)
| Attribute | Value Pattern | Description |
|-----------|---------------|-------------|
| `issuer` | `https://token.actions.githubusercontent.com` | GitHub Token Issuer |
| `attribute_condition` | `assertion.repository == "USER/REPO"` | Locks access to specific repo |
