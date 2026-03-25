# Implementation Plan: Multi-Environment Production Setup

**Branch**: `002-multi-env-setup` | **Date**: 2026-01-20 | **Spec**: [specs/002-multi-env-setup/spec.md](../spec.md)
**Input**: Feature specification from `specs/002-multi-env-setup/spec.md`

## Summary

Implement a production-grade multi-environment setup for Google Cloud Run using Terraform.
The approach uses a directory-based structure (`environments/{dev,staging,prod}`) to isolate state and configuration.
Key features include dedicated Service Accounts with least privilege, Secret Manager integration, and automated monitoring/alerting via Email.

## Technical Context

**Language/Version**: HCL (Terraform >= 1.5)
**Primary Dependencies**: `hashicorp/google` provider (Latest), `hashicorp/google-beta` (for some Cloud Run/Monitoring features if needed)
**Storage**: Google Cloud Storage (GCS) for Terraform State
**Testing**: `terraform validate`, `tflint`, `terraform plan` (CI)
**Target Platform**: Google Cloud Platform (Cloud Run, Artifact Registry, Secret Manager, Cloud Monitoring)
**Project Type**: Infrastructure as Code (Templates)
**Performance Goals**: N/A (Infrastructure provisioning speed is standard)
**Constraints**: Least Privilege (No Editor/Owner roles for runtime SAs), strict environment isolation.
**Scale/Scope**: 3 Environments (Dev, Staging, Prod).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- [x] **IaC First**: All infrastructure defined in Terraform modules.
- [x] **Immutable Artifacts**: Artifact Registry setup included; CI pipeline (future task) will enforce image promotion.
- [x] **Security & Least Privilege**: Dedicated SAs with scoped permissions (Log Writer, Metric Writer, Secret Accessor) enforced.
- [x] **Simplicity**: Using a clear directory structure (`environments/`) instead of complex workspace wrappers.
- [x] **Reusability**: Core logic encapsulated in `modules/` (DRY principle).

## Project Structure

### Documentation (this feature)

```text
specs/002-multi-env-setup/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output (Resource Graph)
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output (Module Inputs/Outputs)
└── tasks.md             # Phase 2 output
```

### Source Code (repository root)

```text
/
├── environments/               # Per-environment configuration
│   ├── dev/
│   │   ├── main.tf             # Instantiates root module
│   │   ├── backend.tf          # GCS backend config
│   │   └── terraform.tfvars    # Environment specific values
│   ├── staging/
│   └── prod/
├── modules/                    # Reusable logic
│   ├── service/                # Cloud Run Service + IAM + Secrets binding
│   ├── networking/             # (Optional) VPC connector if needed later
│   └── monitoring/             # Alert Policies + Notification Channels
└── .github/
    └── workflows/              # CI/CD Pipelines
```

**Structure Decision**: Standard "modules + environments" layout. This is the most readable and standard pattern for Terraform, balancing DRY (via modules) with explicit configuration (via environment directories).

## Complexity Tracking

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| Multiple Modules | Separation of concerns (App vs Monitoring) | Monolithic `main.tf` is hard to maintain and reuse. |