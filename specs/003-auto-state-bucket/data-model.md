# Data Model & Script Interface

**Feature**: `003-auto-state-bucket`

## Script Interface: `bootstrap-state.sh`

### Inputs (Arguments)

| Argument | Description | Required | Example |
|----------|-------------|----------|---------|
| `$1` (First Arg) | **Project ID**: The GCP Project ID where the bucket will be created. | Yes | `my-project-dev` |
| `$2` (Second Arg) | **Bucket Name**: The globally unique name for the GCS bucket. | Yes | `my-project-dev-tfstate` |
| `$3` (Third Arg) | **Region**: The GCP region for the bucket. | No (Default: `europe-west9`) | `us-central1` |

### Outputs (Side Effects)

| Resource | Configuration | Purpose |
|----------|---------------|---------|
| **GCS Bucket** | `gs://$BUCKET_NAME` | Stores `default.tfstate` |
| **Versioning** | `Enabled` | Allows rolling back state file |
| **UBLA** | `Enabled` | Uniform Bucket-Level Access (Security) |

### Exit Codes

- `0`: Success (Bucket created or already existed).
- `1`: Error (Missing arguments, permission denied, invalid name).
