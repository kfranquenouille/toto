# Research & Technical Decisions: Terraform Bootstrap

**Feature**: `004-tf-bootstrap-bucket`
**Date**: 2026-01-20

## 1. Handling Ephemeral State

### Decision
Use local `terraform.tfstate` for the `bootstrap/` module and explicitly instruct users that this state is disposable.

### Rationale
- **Chicken-and-Egg**: We cannot use a remote backend because we are creating the bucket *for* the remote backend.
- **Idempotency**: Terraform's `google_storage_bucket` resource will error if the bucket exists but is not in state (if we delete state).
- **Workaround**: We will use `lifecycle { prevent_destroy = true }` (optional safety) and rely on Terraform's import capability or simple error handling guidance if the bucket already exists.
- **Refinement**: Actually, to match the previous script's robustness (FR-006 "take over management"), we can advise using `terraform import` if the bucket exists, OR simply accept that `apply` works on a fresh project and subsequent runs with existing state work fine. If state is lost, `import` is the recovery path.

## 2. Terraform Resource Configuration

### Decision
Use `google_storage_bucket` resource.

### Configuration
- **Location**: Variable (default `europe-west9`).
- **Versioning**: `versioning { enabled = true }`.
- **UBLA**: `uniform_bucket_level_access = true`.
- **Force Destroy**: `false` (Protect state data).

## 3. Migration from Script

### Decision
Remove `scripts/bootstrap-state.sh` to avoid duplicate tooling.

### Rationale
The `bootstrap/` directory becomes the single source of truth for initialization.
