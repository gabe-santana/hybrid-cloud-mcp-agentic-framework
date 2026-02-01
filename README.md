# 🚀 Hybrid MCP Agent-Orchestrator: GCP + OCI

## 🌐 The Mission
As empresas modernas enfrentam o desafio da **Soberania de Dados vs. Capacidade de Inovação**. Este projeto apresenta uma arquitetura de referência para conectar o poder de raciocínio do **Google Cloud Vertex AI (Gemini 1.5 Pro)** aos dados críticos residentes na **Oracle Cloud Infrastructure (OCI)**.

Utilizando o **Model Context Protocol (MCP)**, estabelecemos uma ponte segura e de baixa latência que permite que Agentes de IA executem "Tools" diretamente sobre o banco de dados Oracle ATP, sem comprometer a segurança ou a integridade dos dados.

---

## 🏗️ Architecture Blueprint

![Arquitetura Híbrida OCI + GCP](./docs/CTD.png)

O ecossistema é dividido em dois pilares estratégicos conectados via **Site-to-Site VPN**:

### 1. The Brain (Google Cloud)
* **Vertex AI Orchestration:** Onde reside o raciocínio dos agentes (Gemini 1.5 Pro) na *AI Hosts Subnet* (`10.128.3.0/24`).
* **MCP Client (Cloud Run):** Gateway serverless que atua como host para a IA, gerenciando o estado da sessão na *Apps Subnet* (`10.200.8.0/28`).
* **Streaming & Data Subnet (`10.128.2.0/24`):**
    * **Pub/Sub:** Barramento de eventos para telemetria de IA e auditoria comportamental.
    * **Memorystore (Redis):** Camada de cache de baixa latência para gerenciamento de contexto de curto prazo e estado dos agentes.
* **HA VPN:** Gateway de alta disponibilidade na *Transit Subnet* (`10.128.0.0/28`) que garante a persistência da conexão com a Oracle.

### 2. The Core Data (Oracle Cloud)
* **MCP Server (OKE):** Microserviços em Kubernetes que expõem capacidades de negócio (Tools) na *Apps Subnet* (`10.200.1.0/24`).
* **Oracle ATP & Object Storage:** O banco de dados transacional e armazenamento de arquivos na *Data Subnet* (`10.200.2.0/27`).
* **OCI Streaming (Kafka):** Ingestão de eventos transacionais e sincronização de estado na *Streaming Subnet* (`10.200.3.0/27`).
* **DRG (Dynamic Routing Gateway):** Hub de roteamento na *Transit Subnet* (`10.200.0.0/28`) que recebe a conexão criptografada vinda do GCP.

---

## 🔒 Networking & Security (The Bridge)

A comunicação entre nuvens é o coração deste projeto. Implementamos uma topologia **Zero-Overlap**:

| Component | CIDR Range | Protocol / Security |
| :--- | :--- | :--- |
| **GCP VPC** | `10.128.0.0/16` | HA VPN Gateway |
| **OCI VCN** | `10.200.0.0/16` | Dynamic Routing Gateway (DRG) |
| **Tunnel** | **IPsec IKEv2** | **AES-256-GCM** Encryption |
| **Routing** | **BGP** | Dynamic Path Selection |

> **Tech Note:** Utilizamos **MTU Clamping (1460 bytes)** para evitar fragmentação de pacotes no tráfego de payloads JSON-RPC do protocolo MCP através do túnel.

---

## 🛠️ Tech Stack

* **Infrastructure:** Terraform (Multi-provider)
* **IA:** Gemini 1.5 Pro via Vertex AI
* **Protocol:** Model Context Protocol (MCP)
* **Compute:** Google Cloud Run & OCI Container Engine for Kubernetes (OKE)
* **Data/Caching:** Oracle ATP & Google Memorystore (Redis)
* **Observability:** Cloud Monitoring (GCP) + OCI Observability & Management

---
