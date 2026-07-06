# Enterprise Zero-Trust Observability Platform

A production-grade, highly available microservices infrastructure engineered on Hetzner Cloud (Germany). This platform implements a robust Zero-Trust security model using kernel-level eBPF routing combined with layer-7 Service Mesh orchestration.

## 🚀 Key Architectural Pillars Implemented

* **Infrastructure-as-Code (IaC):** Modular automated provisioning using Terraform.
* **Configuration Management:** Zero-Downtime multi-node orchestration via Ansible Playbooks.
* **Kernel eBPF Networking:** Complete elimination of legacy iptables/kube-proxy overhead by deploying **Cilium CNI** in `kubeProxyReplacement=true` enforcement mode.
* **Zero-Trust Security Mesh:** Service-to-service cryptographic identity management using an offline-compiled deployment of **Istio Service Mesh**.
* **Declarative Configuration:** Highly clean Monorepo layout isolating core infrastructure from application manifests (`~/enterprise-zero-trust-observability-platform`).

