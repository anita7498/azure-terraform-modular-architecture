resource "azurerm_linux_virtual_machine" "dev-vm" {
  name                = var.vm_detail.name
  resource_group_name = var.vm_detail.resource_group_name
  location            = var.vm_detail.location
  size                = "Standard_D4_v5"
  admin_username      = var.vm_detail.admin_username
  admin_password      = var.vm_detail.admin_password
  network_interface_ids = [var.nic_ids]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}