#############################
# Root variables for ./deployments
#############################

# --- GCP ---
variable "gcp_project_id" {
  description = "GCP Project ID (leave empty to derive from deployments/GCP/gcp_keys.json)"
  type        = string
  default     = "mcp-hybrid-ai"
}

variable "gcp_region" {
  description = "Default GCP region"
  type        = string
  default     = "us-central1"
}

# --- OCI ---
variable "tenancy_ocid" {
  description = "OCI Tenancy OCID"
  type        = string
  default     = "ocid1.tenancy.oc1..aaaaaaaar23mwhpcanwdrttoxhqardlzuoxu7ezfplzepxmcze6dapzcfvxq"
}

variable "user_ocid" {
  description = "OCI User OCID"
  type        = string
  default     = "ocid1.user.oc1..aaaaaaaadtsomp6b3vtotvnolfxxaqwffnpzsmlknqravyukfq2e4fgx5y4a"
}

variable "fingerprint" {
  description = "OCI API key fingerprint"
  type        = string
  default     = "39:ab:e7:61:36:6c:92:cc:52:2d:94:78:1e:c6:b7:11"
}

variable "private_key_path" {
  description = "Path to OCI API private key PEM file (relative to ./deployments/OCI if stored there)"
  type        = string
  default     = "oci_api_key.pem"
}

variable "region" {
  description = "OCI region (e.g. sa-saopaulo-1)"
  type        = string
  default     = "sa-saopaulo-1"
}

variable "compartment_id" {
  description = "Target OCI compartment OCID (can be tenancy OCID)"
  type        = string
  default     = "ocid1.tenancy.oc1..aaaaaaaar23mwhpcanwdrttoxhqardlzuoxu7ezfplzepxmcze6dapzcfvxq"
}

variable "atp_admin_password" {
  description = "ATP admin password (12–30 chars, 1 upper/lower/number; not containing 'admin' nor \" )"
  type        = string
  sensitive   = true
  default     = "StrongP4ssw0rd!"
}

variable "oke_kubernetes_version" {
  description = "OKE Kubernetes version (must be supported in the selected OCI region)"
  type        = string
  default     = "v1.34.1"
}
