# Outputs for the Terraform project

output "cloud_run_url" {
  description = "The URL of the Cloud Run FastAPI service"
  value       = google_cloud_run_v2_service.fastapi_service.uri
}

output "static_site_bucket_url" {
  description = "The URL of the static site Cloud Storage bucket"
  value       = google_storage_bucket.static_site.url
}

output "model_artifacts_bucket_name" {
  description = "The name of the model artifacts Cloud Storage bucket"
  value       = google_storage_bucket.model_artifacts.name
}
