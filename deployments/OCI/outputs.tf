output "vcn_id" {
  description = "OCI VCN ID"
  value       = oci_core_vcn.vcn_oci.id
}

output "drg_id" {
  description = "OCI DRG ID"
  value       = oci_core_drg.drg_hybrid.id
}

output "oke_cluster_id" {
  description = "OKE Cluster ID"
  value       = oci_containerengine_cluster.oke_cluster.id
}

output "subnet_ids" {
  description = "OCI Subnet IDs (OKE, ATP)"
  value       = {
    sb_oke = oci_core_subnet.sb_oke.id
    sb_atp = oci_core_subnet.sb_atp.id
  }
}

output "atp_db_id" {
  description = "Autonomous Database ID"
  value       = oci_database_autonomous_database.atp_db.id
}

output "stream_pool_id" {
  description = "OCI Streaming Pool ID"
  value       = oci_streaming_stream_pool.kafka_pool.id
}
