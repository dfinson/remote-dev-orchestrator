# Remote Dev Orchestrator (Azure AKS + Coder)

This repository provisions a self-hosted remote development orchestration UI on Azure:

- AKS (compute)
- ACR (workspace image registry)
- Coder (single UI to create / stop / manage isolated dev workspaces)

Each workspace is an isolated container where you can:
- Clone a repo fresh
- Create a branch per task
- Run dev servers / tests / AI agents
- Use a browser-based IDE + terminal
- Stop workspaces to save compute

## Prerequisites

Local tools:
- Azure CLI (logged in)
- Terraform >= 1.5
- kubectl
- Helm 3
- Docker

Azure permissions:
- Ability to create resource groups, AKS, and ACR.

## Quick Start

1) Copy tfvars:

    cp terraform/terraform.tfvars.example terraform/terraform.tfvars

Edit terraform/terraform.tfvars with your values.

2) Deploy infrastructure:

    cd terraform
    terraform init
    terraform apply

3) Get AKS credentials:

    az aks get-credentials --resource-group <rg> --name <aks-name>

4) Build and push workspace image:

    ./scripts/build_and_push_workspace_image.sh

5) Open Coder URL from Terraform output and create your first workspace template
   using templates/coder-template.example.hcl.
