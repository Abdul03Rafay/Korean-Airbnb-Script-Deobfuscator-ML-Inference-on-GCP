# Terraform configuration for Cloud Storage bucket hosting static frontend

resource "google_storage_bucket" "static_site" {
  name                        = var.static_bucket_name
  location                    = var.region
  uniform_bucket_level_access = true

  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }
}

resource "google_storage_bucket_access_control" "public_read" {
  bucket = google_storage_bucket.static_site.name
  entity = "allUsers"
  role   = "READER"
}

resource "google_storage_default_object_access_control" "public_read" {
  bucket = google_storage_bucket.static_site.name
  entity = "allUsers"
  role   = "READER"
}
