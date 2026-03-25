# Feature Specification: Terraform Cloud Run Module

**Feature Branch**: `001-terraform-cloudrun-module`  
**Created**: February 24, 2026  
**Status**: Draft  
**Input**: User description: "je veux creer un module terraform reutilisable afin d'y deployer une application en image docker sur Google Cloud Run via terraform"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Deploy a Simple Web Application (Priority: P1)

As a DevOps engineer, I want to deploy a Dockerized web application to Cloud Run using a single Terraform module call so that I can standardize our deployments.

**Why this priority**: Core functionality of the feature.

**Independent Test**: Can be fully tested by deploying a public NGINX image and verifying the generated service URL returns a 200 OK response.

**Acceptance Scenarios**:

1. **Given** a valid Docker image path in GCR/AR, **When** the module is applied, **Then** a Cloud Run service is created and a service URL is provided.
2. **Given** a change in the image tag, **When** the module is reapplied, **Then** the Cloud Run service performs a rolling update to the new version.

---

### User Story 2 - Configure Application Environment (Priority: P2)

As a developer, I want to pass environment variables and resource limits (CPU/Memory) to my application via the module so that the application can run with the correct configuration.

**Why this priority**: Essential for any real-world application requiring configuration.

**Independent Test**: Deploy an app that echoes an environment variable and verify its value via an HTTP request.

**Acceptance Scenarios**:

1. **Given** a list of environment variables in the module configuration, **When** the service is deployed, **Then** the containers have access to those variables.
2. **Given** specific CPU and Memory limits, **When** the service is deployed, **Then** the Cloud Run instance respects those limits.

---

### User Story 3 - Secure Service Access (Priority: P3)

As a security engineer, I want to control whether the service is publicly accessible or restricted to authenticated users so that we can host internal APIs securely.

**Why this priority**: Important for production security and internal services.

**Independent Test**: Deploy a service with internal-only access and verify that unauthenticated requests are blocked (403).

**Acceptance Scenarios**:

1. **Given** the access level is set to "private", **When** the module is applied, **Then** the `allUsers` IAM member is NOT added to the service.

---

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The module MUST create a Google Cloud Run service resource.
- **FR-002**: The module MUST support specifying a container image from Google Artifact Registry or Google Container Registry.
- **FR-003**: The module MUST allow configuration of CPU, Memory, and Port for the container.
- **FR-004**: The module MUST support passing environment variables as a map.
- **FR-005**: The module MUST use the Cloud Run API V2 for resource definition.
- **FR-006**: The module MUST default to private access (no unauthenticated access) unless explicitly configured otherwise.
- **FR-007**: The module MUST support optional VPC Connector integration for internal networking.

### Key Entities

- **Cloud Run Service**: The primary resource representing the deployed application.
- **Docker Image**: The source artifact for the deployment.
- **Service IAM Policy**: The configuration governing who can invoke the service.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A new Cloud Run service can be fully defined and deployed in under 5 minutes using the module.
- **SC-002**: The module reduces the number of boilerplate lines of code for a standard deployment by at least 60% compared to raw resources.
- **SC-003**: 100% of deployments using valid parameters result in a healthy service according to Cloud Run health checks.
