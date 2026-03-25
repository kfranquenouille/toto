# Implementation Tasks: Terraform-based State Bucket Provisioning

**Feature Branch**: `004-tf-bootstrap-bucket`
**Spec**: [specs/004-tf-bootstrap-bucket/spec.md](../spec.md)

## Dependencies

1.  **Phase 1 (Setup)**: Create the `bootstrap/` directory and remove the old script.
2.  **Phase 2 (User Story 1)**: Implement the Terraform bootstrap module.
3.  **Phase 3 (Polish)**: Update documentation.

## Phase 1: Setup

**Goal**: Prepare the project structure.

- [ ] T001 Create `bootstrap/` directory
- [ ] T002 Remove `scripts/bootstrap-state.sh` (as it is replaced by this feature)

## Phase 2: User Story 1 - Terraform Bootstrap

**Goal**: Implement the Terraform configuration to provision the state bucket.
**Spec Story**: [US1] Terraform Bootstrap for State Storage

- [ ] T003 [P] [US1] Create `bootstrap/variables.tf` defining `project_id`, `bucket_name`, and `region` (defaults to europe-west9)
- [ ] T004 [P] [US1] Create `bootstrap/main.tf` defining the `google_storage_bucket` resource with versioning and UBLA enabled
- [ ] T005 [P] [US1] Add `prevent_destroy = true` lifecycle rule to the bucket resource in `bootstrap/main.tf` to prevent accidental deletion
- [ ] T006 [P] [US1] Create `bootstrap/outputs.tf` exposing the `bucket_url`
- [ ] T007 [P] [US1] Create `bootstrap/terraform.tfvars.example` template for users

## Phase 3: Polish & Documentation

**Goal**: Ensure users know how to use this new method.

- [ ] T008 Update root `README.md` to replace the shell script instructions with Terraform bootstrap instructions (referencing the new Quickstart)
- [ ] T009 Add `bootstrap/.gitignore` to ignore `terraform.tfstate` and `.terraform/` (locally managed state)
- [ ] T010 [US1] Create `bootstrap/README.md` documenting the "terraform import" command for recovering access to an existing state bucket if the local state file is lost

## Implementation Strategy

1.  **Single Sprint**: Small feature, can be done sequentially.
2.  **Migration**: The removal of the old script (T002) should happen after the new method is verified, but for this task list, it's part of Phase 1 to clean up the codebase.

## Parallel Execution Examples

- **Developer A**: Implements the Terraform module (T003-T007).
- **Developer B**: Updates documentation (T008).
