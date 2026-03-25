# Research & Technical Decisions: Cloud Run Deployment

**Feature**: `001-deploy-cloudrun-terraform`
**Date**: 2026-01-20

## 1. Workload Identity Federation (WIF) Implementation

### Decision
Use `google_iam_workload_identity_pool` and `google_iam_workload_identity_pool_provider` resources to federate with GitHub Actions.
Use the standard `google-github-actions/auth@v2` action in the CI pipeline.

### Rationale
- **Security**: Eliminates Service Account keys (JSON files), preventing credential leaks.
- **Simplicity**: No need to rotate keys.
- **Pattern**:
    - **Pool**: `github-actions`
    - **Provider**: `github-actions-provider`
    - **Issuer**: `https://token.actions.githubusercontent.com`
    - **Attribute Mapping**:
      - `google.subject` -> `assertion.sub`
      - `attribute.repository` -> `assertion.repository`
    - **Condition**: `assertion.repository == "OWNER/REPO"` (Locks access to this specific repo).

### Alternatives Considered
- **SA Keys**: Explicitly rejected by constitution.
- **OIDC Token Format**: We will use the default OIDC token exchange provided by the action, which sets `GOOGLE_APPLICATION_CREDENTIALS` for Terraform automatically.

## 2. "Hello World" Application Container

### Decision
Use a custom `Dockerfile` based on `nginx:alpine` serving a static HTML file.

### Rationale
- **Lightweight**: Alpine Nginx is extremely small (<10MB), ensuring fast builds and deployments for the template.
- **Extensible**: Users can easily replace the HTML or switch to a Node/Python base image by modifying the Dockerfile.
- **Demonstrative**: Shows how to copy assets into a container, a common requirement.

### Alternatives Considered
- **`us-docker.pkg.dev/cloudrun/container/hello`**: Rejected. Using a pre-built public image doesn't demonstrate the *build* and *push* phases of the CI/CD pipeline, which is a core user story (User Story 2). We need to build *our own* image to test the Artifact Registry integration.
- **Node.js/Python App**: Slightly heavier and requires dependency installation (`npm install`). Nginx is zero-dependency for a static page.

## 3. Terraform Module Structure

### Decision
Create a root `main.tf` that calls local child modules (`./modules/cloud-run`, `./modules/artifact-registry`).

### Rationale
- **Future-Proofing**: Prepares for Feature 002 (Multi-Env) where these same modules will be called by `environments/dev/main.tf`.
- **Encapsulation**: Keeps the logic for Cloud Run service definitions separate from the generic Artifact Registry setup (which is often shared or one-per-project).

### Alternatives Considered
- **Single `main.tf`**: Simpler for now, but requires refactoring later. Better to start with modules.
