resource "azurerm_linux_virtual_machine" "dev-vm" {
  name                = var.vm_detail.name
  resource_group_name = var.vm_detail.resource_group_name
  location            = var.vm_detail.location
  size                = var.vm_detail.size
  admin_username      = var.vm_detail.admin_username
  admin_password      = var.vm_detail.admin_password

  disable_password_authentication = false

  network_interface_ids = [var.nic_ids]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}

resource "azurerm_network_interface_security_group_association" "nsg-nic-association" {
  network_interface_id      = var.nic_ids
  network_security_group_id = var.nsg_id
}