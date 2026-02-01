variable "project_id" {
  description = "GCP project ID"
  type        = string
  default     = ""
}

variable "region" {
  description = "Default GCP region"
  type        = string
  default     = "us-central1"
}

# Optional: raw JSON content of a GCP service account key.
# If empty, the provider uses Application Default Credentials (ADC).
variable "credentials_json" {
  description = "Raw JSON for GCP service account credentials (optional)"
  type        = string
  default     = ""
}
