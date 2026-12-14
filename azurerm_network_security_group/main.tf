resource "azurerm_network_security_group" "dev-nsg" {
  name                = var.nsg_detail.name
  location            = var.nsg_detail.location
  resource_group_name = var.nsg_detail.resource_group_name

  security_rule {
    name                       = "Allow-ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_ranges     = ["22", "80"]
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}