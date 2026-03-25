# Implementation Plan: Standard Cloud Run Deployment Template

**Branch**: `001-deploy-cloudrun-terraform` | **Date**: 2026-01-20 | **Spec**: [specs/001-deploy-cloudrun-terraform/spec.md](../spec.md)
**Input**: Feature specification from `specs/001-deploy-cloudrun-terraform/spec.md`

## Summary

Implement a reusable Cloud Run deployment template using Terraform modules and GitHub Actions.
Key components:
1.  **Terraform Modules**: Encapsulate Cloud Run and Artifact Registry logic.
2.  **Workload Identity**: Secure CI/CD authentication without long-lived keys.
3.  **GitHub Actions**: Automated pipeline for Build -> Push -> Deploy.
4.  **Hello World App**: A minimal Dockerized application for validation.

## Technical Context

**Language/Version**: HCL (Terraform >= 1.5), Dockerfile, YAML (GitHub Actions)
**Primary Dependencies**: `hashicorp/google` provider
**Storage**: Artifact Registry (for Docker images), GCS (for Terraform State - existing/external)
**Testing**: `terraform validate`, `tflint`, `terraform plan`, `docker build`
**Target Platform**: Google Cloud Platform (Cloud Run), GitHub Actions
**Project Type**: Infrastructure as Code (Templates) + Minimal Web App
**Performance Goals**: N/A (Infra provisioning)
**Constraints**: Least Privilege for WIF Service Account.
**Scale/Scope**: Single Service deployment (extensible).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- [x] **IaC First**: All resources defined in Terraform.
- [x] **Immutable Artifacts**: Uses Docker & Artifact Registry.
- [x] **Automated CI/CD**: GitHub Actions workflow defined.
- [x] **Security**: Mandates Workload Identity Federation (FR-005).
- [x] **Simplicity**: "Hello World" default.

## Project Structure

### Documentation (this feature)

```text
specs/001-deploy-cloudrun-terraform/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output (Resource Graph)
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output (Module Inputs)
└── tasks.md             # Phase 2 output
```

### Source Code (repository root)

```text
/
├── app/                        # The "Hello World" application
│   ├── Dockerfile
│   └── index.html (or server.js)
├── modules/                    # Reusable Terraform Modules
│   ├── cloud-run/              # Cloud Run Service definition
│   ├── artifact-registry/      # Repository definition
│   └── workload-identity/      # WIF Pool & Provider setup
├── .github/
│   └── workflows/
│       └── deploy.yaml         # The CI/CD pipeline
├── main.tf                     # Root instantiation (example)
├── variables.tf
└── outputs.tf
```

**Structure Decision**: Modular approach (`modules/`) to allow reusability in the future multi-env setup (Feature 002), while providing a root-level `main.tf` for immediate testing of this feature.

## Complexity Tracking

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| Multiple Modules | Reusability | Monolith `main.tf` makes it hard to reuse Cloud Run logic in multiple envs later. |