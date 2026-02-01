output "network_name" {
  description = "GCP VPC network name"
  value       = google_compute_network.vpc_gcp.name
}

output "router_name" {
  description = "GCP router name"
  value       = google_compute_router.router_bgp.name
}

output "ha_vpn_gateway_name" {
  description = "GCP HA VPN gateway name"
  value       = google_compute_ha_vpn_gateway.ha_gateway.name
}

output "connector_name" {
  description = "Serverless VPC access connector name"
  value       = google_vpc_access_connector.mcp_connector.name
}

output "subnet_names" {
  description = "GCP subnet names"
  value       = {
    serverless = google_compute_subnetwork.subnet_serverless.name
    ai         = google_compute_subnetwork.subnet_ai.name
  }
}
