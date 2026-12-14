resource "azurerm_network_interface" "dev-nic" {
  name                = var.nic_detail.name
  location            = var.nic_detail.location
  resource_group_name = var.nic_detail.resource_group_name

  ip_configuration {
    name                          = "private"
    subnet_id                     = var.ip_subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.pip_id
  }
}
