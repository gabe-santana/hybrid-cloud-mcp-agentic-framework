variable "tenancy_ocid" {
  description = "OCI tenancy OCID"
  type        = string
}

variable "user_ocid" {
  description = "OCI user OCID"
  type        = string
}

variable "fingerprint" {
  description = "API key fingerprint"
  type        = string
}

variable "private_key_path" {
  description = "Path to OCI API private key"
  type        = string
}

variable "region" {
  description = "OCI region"
  type        = string
}

variable "compartment_id" {
  description = "Target compartment OCID"
  type        = string
}

variable "atp_admin_password" {
  description = "Autonomous Database admin password (12-30 chars, 1 upper, 1 lower, 1 number; must not contain \"admin\" or \"\"\")"
  type        = string
  sensitive   = true
}

variable "oke_kubernetes_version" {
  description = "OKE Kubernetes version (must be supported in selected region)"
  type        = string
  default     = "v1.34.1"
}
