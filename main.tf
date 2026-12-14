module "resource_group" {
  source     = "./azurerm_resource_group"
  rg_details = var.resource_group_details
}

module "storage_account" {
  depends_on             = [module.resource_group]
  source                 = "./azurerm_storage_account"
  storage_account_detail = var.storage_account_details
}

module "virtual_network" {
  depends_on  = [module.resource_group]
  source      = "./azurerm_virtual_network"
  vnet_detail = var.virtual_network_details
}

module "subnet" {
  depends_on    = [module.virtual_network]
  source        = "./azurerm_subnet"
  subnet_detail = var.subnet_details
}

module "network_interface" {
  depends_on = [module.subnet]
  source     = "./azurerm_network_interface"
  nic_detail = var.network_interface_details
  pip_id     = module.public_ip.public_ip_id
}

module "network_security_group" {
  depends_on = [ module.resource_group ]
  source     = "./azurerm_network_security_group"
  nsg_detail = var.network_security_group_details
}

module "virtual_machine" {
  depends_on = [ module.subnet ]
  source    = "./azurerm_virtual_machine"
  vm_detail = var.virtual_machine_details
  nic_ids   = module.network_interface.nic_id
  nsg_id    = module.network_security_group.nsg_id
}

module "public_ip" {
  depends_on       = [ module.resource_group ]
  source           = "./azurerm_public_ip"
  public_ip_detail = var.public_ip_details
}
