# IAM roles and service accounts configuration

# The FastAPI service account is already created in main.tf
# Assign roles to the FastAPI service account for Cloud Run invocation and Storage access

resource "google_project_iam_member" "fastapi_storage_access" {
  project = var.project_id
  role    = "roles/storage.objectAdmin"
  member  = "serviceAccount:${google_service_account.fastapi_sa.email}"
}

# The Cloud Run invoker role is assigned via google_cloud_run_v2_service_iam_binding in main.tf

# Additional IAM roles or service accounts can be added here if needed
