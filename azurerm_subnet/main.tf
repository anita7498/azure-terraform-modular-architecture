resource "azurerm_subnet" "dev-subnet" {
  name                 = var.subnet_detail.name
  resource_group_name  = var.subnet_detail.resource_group_name
  virtual_network_name = var.subnet_detail.virtual_network_name
  address_prefixes     = var.subnet_detail.address_prefixes
}