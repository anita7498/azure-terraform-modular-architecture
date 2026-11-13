resource "azurerm_storage_account" "dev-storageaccount" {
  name                     = var.storage_account_detail.name
  resource_group_name      = var.storage_account_detail.resource_group_name
  location                 = var.storage_account_detail.location
  account_tier             = var.storage_account_detail.account_tier
  account_replication_type = var.storage_account_detail.account_replication_type
}

resource "azurerm_storage_container" "state-container" {
  name                  = "terraform-state"
  storage_account_id    = azurerm_storage_account.dev-storageaccount.id
  container_access_type = "private"
}