module "resource_group" {
  source = "./azurerm_resource_group"
  rg_details = var.resource_group_details
}

module "storage_account" {
  source = "./azurerm_storage_account"
  storage_account_detail = var.storage_account_details
}

module "virtual_network" {
  source = "./azurerm_virtual_network"
  vnet_detail = var.virtual_network_details
}

module "subnet" {
  source = "./azurerm_subnet"
  subnet_detail = var.subnet_details
}