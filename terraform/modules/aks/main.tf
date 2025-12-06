resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = var.location
  resource_group_name = var.rg_name
  dns_prefix          = "${var.aks_name}-dns"

  kubernetes_version = "1.34.0"

  default_node_pool {
    name           = "system"
    node_count     = var.node_count
    vm_size        = "Standard_A2_v2"
    vnet_subnet_id = var.subnet_id
  }

  identity {
    type = "SystemAssigned"
  }

  oms_agent {
    log_analytics_workspace_id = var.log_analytics_workspace_id
  }

  network_profile {
  network_plugin     = "azure"
  load_balancer_sku  = "standard"
  network_policy     = "azure"

  service_cidr       = "10.2.0.0/16"
  dns_service_ip     = "10.2.0.10"
}


}