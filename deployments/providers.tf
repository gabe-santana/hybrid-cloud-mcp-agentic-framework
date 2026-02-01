terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
    null = {
      source  = "hashicorp/null"
      version = ">= 3.2.1"
    }
  }
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
  # Prefer module-local key; fallback to root-level key if present
  credentials = try(file("${path.module}/GCP/gcp_keys.json"), try(file("${path.module}/gcp_keys.json"), null))
}
