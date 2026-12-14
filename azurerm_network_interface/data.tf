data "azurerm_subnet" "dev-subnet-data" {
  name                 = "dev-subnet"
  virtual_network_name = "dev-vnet"
  resource_group_name  = "rg-demo-centind"
}