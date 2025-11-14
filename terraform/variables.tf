# Input variables for the Terraform project

variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region to deploy resources"
  type        = string
  default     = "us-central1"
}

variable "container_image" {
  description = "The container image for the FastAPI backend"
  type        = string
}

variable "static_bucket_name" {
  description = "The name of the Cloud Storage bucket for the static frontend"
  type        = string
}

variable "model_bucket_name" {
  description = "The name of the Cloud Storage bucket for model artifacts and logs"
  type        = string
}

variable "state_bucket" {
  description = "The name of the Cloud Storage bucket for Terraform remote state"
  type        = string
}
