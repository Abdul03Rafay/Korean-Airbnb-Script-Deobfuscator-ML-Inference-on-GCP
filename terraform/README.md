# Korean Airbnb Script Deobfuscator ML Inference on GCP

## Overview
This Terraform project deploys a prototype-level infrastructure on Google Cloud Platform (GCP) to support machine learning inference for a Korean "Airbnb Script" deobfuscation system. It includes:

- A FastAPI backend API deployed on Cloud Run (serverless container service).
- A static frontend hosted on a Cloud Storage bucket configured for website hosting.
- Cloud Storage buckets for model artifacts and logs with lifecycle management.
- IAM roles and service accounts for secure access control.
- Cloud Logging and Monitoring with alert policies for operational visibility.

The architecture prioritizes cost optimization and simplicity for early-stage deployment.

## Architecture Diagram

```mermaid
graph LR
  FrontendStorage["Cloud Storage Bucket for Static Frontend"]
  ModelStorage["Cloud Storage Bucket for Model Artifacts and Logs"]
  BackendAPI["Cloud Run FastAPI Backend"]
  IAM["Cloud IAM Roles and Service Accounts"]
  Logging["Cloud Logging and Monitoring"]

  FrontendStorage --> BackendAPI
  ModelStorage --> BackendAPI
  BackendAPI --> IAM
  BackendAPI --> Logging
```

## Prerequisites

- A Google Cloud project with billing enabled.
- Terraform 1.3.0 or newer installed.
- A container image for the FastAPI backend pushed to a container registry (e.g., Google Container Registry or Artifact Registry).
- A Cloud Storage bucket for Terraform remote state.

## Usage

1. Clone this repository.
2. Configure the input variables in `terraform.tfvars` or via CLI:

```hcl
project_id       = "your-gcp-project-id"
region           = "us-central1"
container_image  = "gcr.io/your-project/fastapi-backend:latest"
static_bucket_name = "your-static-site-bucket"
model_bucket_name  = "your-model-artifacts-bucket"
state_bucket       = "your-terraform-state-bucket"
```

3. Initialize Terraform:

```bash
terraform init
```

4. Preview the planned changes:

```bash
terraform plan
```

5. Apply the configuration:

```bash
terraform apply
```

6. Outputs will show the Cloud Run service URL and bucket URLs.

## Variables

| Name               | Description                                    |
|--------------------|------------------------------------------------|
| project_id         | The GCP project ID                             |
| region             | The GCP region to deploy resources (default: us-central1) |
| container_image    | The container image for the FastAPI backend   |
| static_bucket_name | The name of the Cloud Storage bucket for the static frontend |
| model_bucket_name  | The name of the Cloud Storage bucket for model artifacts and logs |
| state_bucket       | The name of the Cloud Storage bucket for Terraform remote state |

## Outputs

| Name                   | Description                                  |
|------------------------|----------------------------------------------|
| cloud_run_url          | The URL of the Cloud Run FastAPI service     |
| static_site_bucket_url | The URL of the static site Cloud Storage bucket |
| model_artifacts_bucket_name | The name of the model artifacts Cloud Storage bucket |

## Notes

- This project uses Cloud Run v2 service resource.
- The Cloud Run service account has minimal roles for invocation and storage access.
- The static site bucket is publicly accessible for hosting frontend assets.
- Lifecycle rules on the model artifacts bucket delete objects older than 30 days.
- Monitoring includes a sample alert policy for high CPU usage on Cloud Run.

## License

This project is provided as-is without warranty.


This Terraform project deploys infrastructure on Google Cloud Platform (GCP) to support a machine learning inference backend and static frontend for the Korean Airbnb Script Deobfuscator application.

## Components

- **Cloud Run Service:** A FastAPI backend deployed as a Cloud Run service with a dedicated service account.
- **Cloud Storage Buckets:**
  - Model artifacts bucket for storing ML model files and logs.
  - Static site bucket hosting the frontend static files with public read access.
- **IAM Roles:** Proper IAM bindings for service accounts to access storage and invoke Cloud Run.
- **Monitoring:** Alert policy for high CPU usage on the Cloud Run service.
- **Terraform Backend:** Uses a GCS bucket for remote state storage.

## Usage

1. Set the required input variables either via `terraform.tfvars` or CLI:
   - `project_id`: Your GCP project ID.
   - `region`: GCP region (default: `us-central1`).
   - `container_image`: Container image URL for the FastAPI backend.
   - `static_bucket_name`: Name for the static site Cloud Storage bucket.
   - `model_bucket_name`: Name for the model artifacts Cloud Storage bucket.
   - `state_bucket`: Name of the GCS bucket for Terraform remote state.

2. Initialize Terraform:
   ```
   terraform init
   ```

3. Review the plan:
   ```
   terraform plan
   ```

4. Apply the configuration:
   ```
   terraform apply
   ```

## Outputs

- `cloud_run_url`: URL of the deployed Cloud Run FastAPI service.
- `static_site_bucket_url`: URL of the static site bucket.
- `model_artifacts_bucket_name`: Name of the model artifacts bucket.

## Notes

- Ensure the GCP project and required APIs (Cloud Run, Cloud Storage, Monitoring) are enabled.
- No sensitive data is stored in this configuration; secrets should be managed externally.
- Customize IAM roles and policies as needed for your security requirements.
