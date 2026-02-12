resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = "Basic"
  admin_enabled       = true
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_cluster_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "remotedev"

  default_node_pool {
    name       = "default"
    node_count = var.node_count
    vm_size    = var.node_vm_size
  }

  identity {
    type = "SystemAssigned"
  }
}

resource "helm_release" "coder" {
  name       = "coder"
  namespace  = "coder"
  repository = "https://helm.coder.com"
  chart      = "coder"
  create_namespace = true
}

resource "kubernetes_service" "coder_lb" {
  metadata {
    name      = "coder-public"
    namespace = "coder"
  }

  spec {
    type = "LoadBalancer"

    port {
      port        = 80
      target_port = 8080
    }

    selector = {
      app = "coder"
    }
  }
}
