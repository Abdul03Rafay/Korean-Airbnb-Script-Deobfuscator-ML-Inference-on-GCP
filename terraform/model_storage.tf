# Terraform configuration for Cloud Storage bucket for model artifacts and logs

resource "google_storage_bucket" "model_artifacts" {
  name          = var.model_bucket_name
  location      = var.region
  storage_class = "STANDARD"
  force_destroy = true

  uniform_bucket_level_access = true

  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      age = 30
    }
  }
}

resource "google_storage_bucket_iam_binding" "artifact_writer" {
  bucket = google_storage_bucket.model_artifacts.name
  role   = "roles/storage.objectAdmin"
  members = [
    "serviceAccount:${google_service_account.fastapi_sa.email}",
  ]
}
