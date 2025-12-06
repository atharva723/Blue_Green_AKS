terraform {
  required_version = ">=1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

# 1. Resource Group
module "resource_group" {
  source   = "./modules/resource_group"
  rg_name  = var.rg_name
  location = var.location
}

# 2. Network
module "network" {
  source             = "./modules/network"
  rg_name            = module.resource_group.rg_name
  location           = var.location
  vnet_address_space = var.vnet_address_space
  subnet_prefix      = var.subnet_prefix
}

# 3. ACR
module "acr" {
  source   = "./modules/acr"
  rg_name  = module.resource_group.rg_name
  location = var.location
  acr_name = var.acr_name
}

# 4. Log Analytics
module "log_analytics" {
  source         = "./modules/log_analytics"
  rg_name        = module.resource_group.rg_name
  location       = var.location
  workspace_name = var.workspace_name
}

# 5. AKS Cluster
module "aks" {
  source     = "./modules/aks"
  rg_name    = module.resource_group.rg_name
  location   = var.location
  aks_name   = var.aks_name
  node_count = var.node_count

  subnet_id                  = module.network.subnet_id
  log_analytics_workspace_id = module.log_analytics.workspace_id
  acr_id                     = module.acr.acr_id
}
