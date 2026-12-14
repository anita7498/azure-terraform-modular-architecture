resource "azurerm_public_ip" "dev-pip" {
  name                = var.public_ip_detail.name
  resource_group_name = var.public_ip_detail.resource_group_name
  location            = var.public_ip_detail.location
  allocation_method   = "Static"
}
