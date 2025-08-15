resource "azurerm_public_ip" "lastpublicip" {
  name                = var.pip
  resource_group_name = var.rg_name
  location            = var.rg_location
  allocation_method   = var.allocation_method

}