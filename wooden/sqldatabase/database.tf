resource "azurerm_mssql_database" "lastdatabase" {
  name         = var.databasename
  server_id    = data.azurerm_mssql_server.serverdata.id
  max_size_gb  = 2
  sku_name     = "S0"
  enclave_type = "VBS"

}

data "azurerm_mssql_server" "serverdata" {
  name                = var.sqlserveraman
  resource_group_name = var.rg_name
}

