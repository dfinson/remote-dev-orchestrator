<p align="center">
  <img src="https://github.com/user-attachments/assets/d525a104-c93e-40a8-a8c4-5a157e705409"
       alt="Remote Dev Orchestrator Logo"
       width="320" />
</p>

# Remote Dev Orchestrator (Azure AKS + Coder)

This repository provisions a self-hosted remote development orchestration platform on Azure.

It deploys:

- **AKS** — Kubernetes compute layer  
- **ACR** — Container registry for workspace images  
- **Coder** — A unified UI to create, stop, and manage isolated development workspaces  

Each workspace is an isolated container environment where you can:

- Clone a repository from scratch  
- Create a branch per task or issue  
- Run development servers, tests, or AI agents  
- Use a browser-based IDE with full terminal access  
- Stop or delete workspaces to reclaim compute resources  

---

## Prerequisites

### Local Tools

- Azure CLI (authenticated and targeting the correct subscription)  
- Terraform >= 1.5  
- kubectl  
- Helm 3  
- Docker  

### Azure Permissions

- Ability to create resource groups  
- Permission to provision AKS clusters  
- Permission to create Azure Container Registries  

---

## Quick Start

### 1. Configure Terraform Variables

Copy the example configuration:

    cp terraform/terraform.tfvars.example terraform/terraform.tfvars

Edit `terraform/terraform.tfvars` with your desired values.  
Note: The ACR name must be globally unique.

---

### 2. Deploy Infrastructure

    cd terraform
    terraform init
    terraform apply

Terraform will provision:

- Resource Group  
- AKS cluster  
- ACR  
- Coder (via Helm)  
- Public LoadBalancer for Coder  

---

### 3. Retrieve AKS Credentials

    az aks get-credentials --resource-group <rg> --name <aks-name>

---

### 4. Build and Push the Workspace Image

    ./scripts/build_and_push_workspace_image.sh

This builds the generic development workspace image and pushes it to ACR.

---

### 5. Create a Workspace Template in Coder

Open the Coder URL from Terraform output.

Create your first template using:

    templates/coder-template.example.hcl

Configure:

- Container image (your ACR image)  
- CPU and memory limits  
- Optional environment variables (e.g., REPO_URL, BRANCH_NAME, STARTUP_CMD)  

You can now create isolated workspaces per task directly from the Coder dashboard.
