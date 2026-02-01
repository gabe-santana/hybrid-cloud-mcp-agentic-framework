# --- NETWORK CONFIGURATION ---
resource "google_compute_network" "vpc_gcp" {
  name                    = "vpc-gcp-hybrid"
  auto_create_subnetworks = false
  depends_on              = [google_project_service.compute]
}

# Subnet para Cloud Run (VPC Access Connector)
resource "google_compute_subnetwork" "subnet_serverless" {
  name          = "sb-gcp-serverless-access"
  ip_cidr_range = "10.128.1.0/28"
  network       = google_compute_network.vpc_gcp.id
  region        = "us-central1"
  depends_on    = [google_project_service.compute]
}

# Subnet para AI Workloads & Pub/Sub Endpoints
resource "google_compute_subnetwork" "subnet_ai" {
  name          = "sb-gcp-ai-workloads"
  ip_cidr_range = "10.128.2.0/24"
  network       = google_compute_network.vpc_gcp.id
  region        = "us-central1"
  depends_on    = [google_project_service.compute]
}

# --- SERVERLESS & AI SERVICES ---
# Conector para o Cloud Run sair pela VPN
resource "google_vpc_access_connector" "mcp_connector" {
  name          = "mcp-vpc-conn"
  region        = "us-central1"
  machine_type  = "e2-micro"
  subnet {
    name = google_compute_subnetwork.subnet_serverless.name
  }
  min_instances = 2
  max_instances = 3
  depends_on    = [google_project_service.compute, google_project_service.serverless_vpc_access]
  lifecycle {
    ignore_changes = [
      min_instances,
      max_instances,
    ]
  }
}

# Pub/Sub Topic (Event Bus)
resource "google_pubsub_topic" "ai_events" {
  name = "topic-ai-intent-events"
  labels     = { stack = "gcp", project = "hybrid-mcp" }
  depends_on = [google_project_service.pubsub]
}

# --- CONNECTIVITY (HA VPN) ---
resource "google_compute_ha_vpn_gateway" "ha_gateway" {
  name    = "gw-gcp-to-oci"
  network = google_compute_network.vpc_gcp.id
  region  = "us-central1"
  depends_on = [google_project_service.compute]
}

resource "google_compute_router" "router_bgp" {
  name    = "rt-gcp-bgp"
  network = google_compute_network.vpc_gcp.name
  bgp {
    asn = 65001 # ASN do Google
  }
  depends_on = [google_project_service.compute]
}

# --- IAM & AI ---
# Vertex AI enablement will be added after core APIs are enabled

# --- PROJECT SERVICES (API ENABLEMENT) ---
resource "google_project_service" "cloudresourcemanager" {
  service = "cloudresourcemanager.googleapis.com"
}

resource "google_project_service" "compute" {
  service    = "compute.googleapis.com"
  depends_on = [google_project_service.cloudresourcemanager]
}

resource "google_project_service" "pubsub" {
  service    = "pubsub.googleapis.com"
  depends_on = [google_project_service.cloudresourcemanager]
}

# Serverless VPC Access API (needed for VPC Access Connector)
resource "google_project_service" "serverless_vpc_access" {
  service    = "vpcaccess.googleapis.com"
  depends_on = [google_project_service.cloudresourcemanager]
}