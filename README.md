
# Welcome to your CloudGo AI Project: Korean Airbnb Script Deobfuscator ML Inference on GCP

## Project Info

**URL**: https://cloudgoai.app/Home#Chat/IFhnLR0c2CLqm1hu6ZB0

This repository contains a **Terraform project generated with CloudGo AI**.

It is scaffolded with:
- **Deployment scripts** for installing required tools and deploying infrastructure.
- **Validation scripts** (linting, security checks) to ensure correctness.


For more details about the Terraform code itself, see the [terraform/README.md](./terraform/README.md).

---

## Quickstart

You can use this project locally or though github actions.

### Local

```sh
# 1. Clone this repository
git clone <your-repo-url>
cd Korean Airbnb Script Deobfuscator ML Inference on GCP

# 2. Install dependencies (choose one provider)
./scripts/install.sh aws
or:
./scripts/install.sh gcp
or:
./scripts/install.sh azure

# 3. Validate the configuration
./scripts/check.sh

# 4. Deploy the infrastructure
./scripts/deploy.sh
```

Read the [github workflow doc](docs/cicd-setup-gcp.md) for more details on how to use the github actions instead.

---

## Requirements

- Terraform (installed automatically via scripts/install.sh, but you can install manually if preferred).
- Cloud provider CLI (AWS CLI, gcloud CLI, or Azure CLI depending on the selected provider).
- GitHub Actions (optional) for CI/CD automation.
- Infracost if you want to re-run or adjust cost estimation.

---

## How can I edit this code?

You can work with this project in multiple ways:

**Use CloudGo AI**  
Return to your [CloudGo AI Project](https://cloudgoai.app/Home#Chat/IFhnLR0c2CLqm1hu6ZB0) and keep prompting.  
Any changes made in CloudGo AI can be committed with the github button to this repo.

**Use your preferred IDE**  
Clone this repo locally and push changes. All changes will remain compatible with CloudGo AI.  

**Edit directly in GitHub**  
Navigate to any file in GitHub, click the pencil icon, make edits, and commit.

**Use GitHub Codespaces**  
Click the "Code" button in your repository, choose "Codespaces", and launch a new development environment directly in your browser.

---

## Generation Prompt
The following prompt was used to generate this project:

can you inspect what is in this repo

---

## References

- [Deployment instructions](./deploy.md)  
- [Provider-specific deployment instructions](./docs/deploy_gcp.md)  
- [Cost estimate (Infracost)](./docs/infracost.json)  
- [Terraform project README](./terraform/README.md)  

---

## Terraform Documentation Found
| Metric                               | Value                   |
|--------------------------------------|-------------------------|
| Total Nodes Scanned                 | 8,621         |
| Relevant Files Analyzed             | 112         |
| Context Files Selected              | 11           |

## Documentation Links
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_access_control](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_access_control)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_v2_service](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_v2_service)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_iam](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_iam)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_default_object_access_control](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_default_object_access_control)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/monitoring_metric_descriptor](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/monitoring_metric_descriptor)
- [https://terraform-provider-google/getting_started.html.markdown](https://terraform-provider-google/getting_started.html.markdown)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_v2_service_iam](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_v2_service_iam)
- [https://terraform-provider-google/README.md](https://terraform-provider-google/README.md)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/monitoring_alert_policy](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/monitoring_alert_policy)

