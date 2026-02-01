terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }
}

provider "google" {
  # Prefer explicit project_id; rely on ADC unless credentials_json is provided
  project     = var.project_id
  region      = var.region
  # If credentials_json is empty, fall back to local files: first module-local, then root-level
  credentials = length(trimspace(var.credentials_json)) > 0 ? var.credentials_json : try(file("gcp_keys.json"), try(file("../gcp_keys.json"), null))
}
