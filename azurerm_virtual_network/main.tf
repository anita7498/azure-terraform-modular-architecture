resource "azurerm_virtual_network" "dev-vnet" {
  name                = var.vnet_detail.name
  location            = var.vnet_detail.location
  resource_group_name = var.vnet_detail.resource_group_name
  address_space       = var.vnet_detail.address_space
}