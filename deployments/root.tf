# deployments/root.tf

module "google_cloud" {
  source     = "./GCP"
  project_id = var.gcp_project_id
  region     = var.gcp_region
}

module "oracle_cloud" {
  source                  = "./OCI"
  tenancy_ocid            = var.tenancy_ocid
  user_ocid               = var.user_ocid
  fingerprint             = var.fingerprint
  private_key_path        = var.private_key_path
  region                  = var.region
  compartment_id          = var.compartment_id
  atp_admin_password      = var.atp_admin_password
  oke_kubernetes_version  = var.oke_kubernetes_version
}

# Lightweight logical link to help visualization: creates a dependency edge
resource "null_resource" "link_oci_gcp" {
  triggers = {
    oci_drg_id          = module.oracle_cloud.drg_id
    gcp_ha_vpn_gateway  = module.google_cloud.ha_vpn_gateway_name
  }
}