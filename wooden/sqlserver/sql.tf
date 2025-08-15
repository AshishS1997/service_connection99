# resource "azurerm_mssql_server" "server" {
#   name                         = var.sqlservername
#   resource_group_name          = var.rg_name
#   location                     = var.rg_location
#   version                      = "12.0"
#   minimum_tls_version          = "1.2"

#   administrator_login          = var.admin_login
#   administrator_login_password = var.admin_password

# public_network_access_enabled = false

# }

resource "azurerm_mssql_server" "server" {
  name                         = var.sqlservername
  resource_group_name          = var.rg_name
  location                     = var.rg_location
  version                      = "12.0"
  administrator_login          = var.admin_login
  administrator_login_password = var.admin_password

  public_network_access_enabled = false
  minimum_tls_version           = "1.2"
}

resource "azurerm_storage_account" "example" {
  name                     = "secureauditstore"
  resource_group_name      = var.rg_name
  location                 = var.rg_location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  minimum_tls_version      = "1.2"
}

resource "azurerm_mssql_server_extended_auditing_policy" "example" {
  server_id                   = azurerm_mssql_server.server.id
  storage_endpoint            = "https://${azurerm_storage_account.example.name}.blob.core.windows.net/"
  storage_account_access_key  = azurerm_storage_account.example.primary_access_key
  retention_in_days           = 30
}
