resource "azurerm_subnet" "lastsubnet" {
  name                 = var.subnet
  resource_group_name  = var.rg_name
  virtual_network_name = var.vnetname
  address_prefixes     = var.address_prefixes
}
