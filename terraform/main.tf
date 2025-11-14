# Main Terraform configuration for Korean Airbnb Script Deobfuscator ML Inference on GCP

# Cloud Run service for FastAPI backend
resource "google_service_account" "fastapi_sa" {
  account_id   = "fastapi-service-account"
  display_name = "FastAPI Service Account"
}

resource "google_cloud_run_v2_service" "fastapi_service" {
  name     = "fastapi-backend"
  location = var.region

  template {
    containers {
      image = var.container_image
      env {
        name  = "ENV_VAR"
        value = "value"
      }
    }
    service_account = google_service_account.fastapi_sa.email
  }

  scaling {
    max_instance_count = 10
  }
}

resource "google_cloud_run_v2_service_iam_binding" "invoker_binding" {
  project  = var.project_id
  location = google_cloud_run_v2_service.fastapi_service.location
  service  = google_cloud_run_v2_service.fastapi_service.name

  role = "roles/run.invoker"
  members = [
    "serviceAccount:${google_service_account.fastapi_sa.email}",
  ]
}
