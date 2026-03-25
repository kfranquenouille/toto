# Feature Specification: Terraform-based State Bucket Provisioning

**Feature Branch**: `004-tf-bootstrap-bucket`
**Created**: 2026-01-20
**Status**: Draft
**Input**: User description: "modifie moi la façon de gerer le bucket GCP par un terraform dont l'etat tfstate pourra ne pas être sauvegardé mais qui reprend les memes fonctionnalités et usage"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Terraform Bootstrap for State Storage (Priority: P1)

As a DevOps Engineer, I want to use Terraform to provision the GCS bucket for remote state management, so that I can maintain consistency in the project's infrastructure-as-code approach while acknowledging that the state for the bucket itself is ephemeral.

**Why this priority**: It replaces an imperative script with a declarative approach, aligning with modern IaC standards while solving the bootstrap cycle.

**Independent Test**:
1. Navigate to the bootstrap directory.
2. Provide project and bucket variables.
3. Run `terraform apply`.
4. Verify bucket creation with correct settings (Versioning, UBLA).
5. Verify that the local `terraform.tfstate` can be safely deleted or ignored.

**Acceptance Scenarios**:

1. **Given** a GCP project, **When** I run the Terraform bootstrap apply, **Then** a GCS bucket is created with versioning enabled and uniform bucket-level access.
2. **Given** the bucket exists, **When** I run the apply again, **Then** Terraform identifies no changes (idempotency).
3. **Given** the bucket is created, **When** I delete the local `terraform.tfstate` file, **Then** the bucket remains unaffected and subsequent runs (with fresh state) correctly identify it already exists if `import` logic or `idempotent` resource patterns are used.

---

### Edge Cases

- **Existing Bucket**: Terraform must handle if the bucket was previously created manually or by the old script.
- **State Loss**: Since state isn't saved, subsequent runs must be able to "take over" management or simply validate existence without failing.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The solution MUST provide a Terraform configuration (e.g., in `bootstrap/`) to provision a GCS bucket.
- **FR-002**: The bucket MUST be configured with **Object Versioning** enabled.
- **FR-003**: The bucket MUST enforce **Uniform Bucket-Level Access**.
- **FR-004**: The configuration MUST NOT require a remote backend (it uses local state by design).
- **FR-005**: The configuration MUST accept `project_id`, `bucket_name`, and `region` as variables.
- **FR-006**: The solution SHOULD include a wrapper script or instructions to make the "apply and ignore state" workflow easy for users.

### Key Entities

- **Bootstrap Configuration**: The Terraform code responsible for the initial storage setup.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: The bucket is successfully provisioned using `terraform apply` with zero manual Console steps.
- **SC-002**: The resulting bucket configuration matches the security standards (Versioning=On, UBLA=On).
- **SC-003**: The process is documented such that a user understands why the local state is not preserved.