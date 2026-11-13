resource "azurerm_resource_group" "rg-dev" {
  name     = var.rg_details.name
  location = var.rg_details["location"]
}