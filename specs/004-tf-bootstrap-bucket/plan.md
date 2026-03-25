# Implementation Plan: Terraform-based State Bucket Provisioning

**Branch**: `004-tf-bootstrap-bucket` | **Date**: 2026-01-20 | **Spec**: [specs/004-tf-bootstrap-bucket/spec.md](../spec.md)
**Input**: Feature specification from `specs/004-tf-bootstrap-bucket/spec.md`

## Summary

Replace the imperative `bootstrap-state.sh` script with a declarative Terraform module (`bootstrap/`) to provision the GCS state bucket.
This allows managing the state bucket using standard Terraform syntax, acknowledging that the state file for this specific bootstrap step is ephemeral (local) and can be discarded, as the bucket creation is a one-time setup.

## Technical Context

**Language/Version**: HCL (Terraform >= 1.5)
**Primary Dependencies**: `hashicorp/google` provider
**Storage**: Google Cloud Storage (GCS)
**Testing**: Manual `terraform apply` validation
**Target Platform**: Local Developer Machine
**Project Type**: Infrastructure Bootstrap
**Performance Goals**: N/A
**Constraints**: Local state only (no backend config).
**Scale/Scope**: Single bucket provisioning.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- [x] **IaC First**: Fully compliant. Moves bucket creation from Bash to Terraform.
- [x] **Simplicity**: Uses a standalone `bootstrap/` directory to isolate this "local state" logic from the main remote-state configuration.
- [x] **Security**: Enforces UBLA and Versioning via Terraform resources.

## Project Structure

### Documentation (this feature)

```text
specs/004-tf-bootstrap-bucket/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
└── tasks.md             # Phase 2 output
```

### Source Code (repository root)

```text
/
├── bootstrap/           # NEW: Dedicated bootstrap module
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── scripts/
│   └── bootstrap-state.sh  # TO REMOVE: Replaced by Terraform
```

**Structure Decision**: A dedicated `bootstrap/` directory is the standard pattern for infrastructure prerequisites that cannot be managed by the main state.

## Complexity Tracking

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| Local State | Bootstrap paradox (need bucket to store state) | Bash script was simpler but less consistent with "IaC First" principle. |