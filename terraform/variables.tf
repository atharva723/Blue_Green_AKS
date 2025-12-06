variable "rg_name" {
  default = "rg-capstone1-grp4"
}

variable "location" {
  default = "centralus"
}

variable "vnet_address_space" {
  default = "10.0.0.0/16"
}

variable "subnet_prefix" {
  default = "10.0.1.0/24"
}

variable "acr_name" {
  description = "Must be globally unique"
}

variable "workspace_name" {
  default = "law-aks-capstone1-grp4"
}

variable "aks_name" {
  default = "aks-capstone1-grp4"
}

variable "node_count" {
  default = 2
}
