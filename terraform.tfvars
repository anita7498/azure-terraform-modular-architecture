resource_group_details = {
  name     = "rg-demo-centind"
  location = "Central India"
}

storage_account_details = {
  name                     = "storageacctv4centind"
  resource_group_name      = "rg-demo-centind"
  location                 = "Canada Central"
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

virtual_network_details = {
  name                = "dev-vnet"
  location            = "Canada Central"
  resource_group_name = "rg-demo-centind"
  address_space       = ["172.143.0.0/22"]
}

subnet_details = {
  name                 = "dev-subnet"
  resource_group_name  = "rg-demo-centind"
  virtual_network_name = "dev-vnet"
  address_prefixes     = ["172.143.1.0/27"]
}

network_interface_details = {
  name                = "dev-nic"
  location            = "Canada Central"
  resource_group_name = "rg-demo-centind"
}

virtual_machine_details = {
  name                = "dev-vm"
  resource_group_name = "rg-demo-centind"
  location            = "Canada Central"
  size                = "Standard_D2als_v7"
  admin_username      = "azureuser"
  admin_password      = "azurevm@2026"
}

network_security_group_details = {
  name                = "dev-nsg"
  location            = "Canada Central"
  resource_group_name = "rg-demo-centind"
}

public_ip_details = {
  name                = "dev-vm-pip"
  resource_group_name = "rg-demo-centind"
  location            = "Canada Central"
}