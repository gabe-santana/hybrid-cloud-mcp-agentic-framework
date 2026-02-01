# --- NETWORK CONFIGURATION ---
locals {
  oci_tags = {
    stack   = "oci"
    project = "hybrid-mcp"
  }
}
resource "oci_core_vcn" "vcn_oci" {
  cidr_block     = "10.200.0.0/16"
  compartment_id = var.compartment_id
  display_name   = "vcn-oci-core"
  freeform_tags  = local.oci_tags
}

# Subnet para OKE (MCP Servers)
resource "oci_core_subnet" "sb_oke" {
  cidr_block     = "10.200.1.0/24"
  vcn_id         = oci_core_vcn.vcn_oci.id
  compartment_id = var.compartment_id
  display_name   = "sb-oci-oke-services"
  freeform_tags  = local.oci_tags
}

# Subnet para ATP (Banco de Dados) - Privada
resource "oci_core_subnet" "sb_atp" {
  cidr_block     = "10.200.2.0/27"
  vcn_id         = oci_core_vcn.vcn_oci.id
  compartment_id = var.compartment_id
  display_name   = "sb-oci-atp-private"
  prohibit_public_ip_on_vnic = true
  freeform_tags  = local.oci_tags
}

# --- DATA & STREAMING SERVICES ---
# Oracle Autonomous Transaction Processing (ATP)
resource "oci_database_autonomous_database" "atp_db" {
  compartment_id           = var.compartment_id
  db_name                  = "mcpdb"
  cpu_core_count           = 1
  data_storage_size_in_tbs = 1
  display_name             = "atp_mcp_core"
  db_workload              = "OLTP"
  is_free_tier             = true
  admin_password           = var.atp_admin_password
  freeform_tags            = local.oci_tags
  lifecycle {
    ignore_changes = [
      freeform_tags,
      admin_password,
      cpu_core_count,
      data_storage_size_in_tbs,
      display_name,
      db_workload,
      is_free_tier,
    ]
  }
}

# OCI Streaming (Kafka Compatible)
resource "oci_streaming_stream_pool" "kafka_pool" {
  compartment_id = var.compartment_id
  name           = "pool-kafka-events"
  freeform_tags  = local.oci_tags
}

# --- COMPUTE (OKE Cluster) ---
resource "oci_containerengine_cluster" "oke_cluster" {
  compartment_id     = var.compartment_id
  kubernetes_version = var.oke_kubernetes_version
  name               = "oke-mcp-cluster"
  vcn_id             = oci_core_vcn.vcn_oci.id
  endpoint_config {
    is_public_ip_enabled = false
    subnet_id            = oci_core_subnet.sb_oke.id
  }
  options {
    add_ons { is_kubernetes_dashboard_enabled = false }
  }
  freeform_tags = local.oci_tags
}

# --- CONNECTIVITY (DRG) ---
resource "oci_core_drg" "drg_hybrid" {
  compartment_id = var.compartment_id
  display_name   = "drg-to-gcp-hybrid"
  freeform_tags  = local.oci_tags
}

resource "oci_core_drg_attachment" "drg_attach_vcn" {
  drg_id       = oci_core_drg.drg_hybrid.id
  vcn_id       = oci_core_vcn.vcn_oci.id
  display_name = "drg-attach-vcn"
  freeform_tags = local.oci_tags
}