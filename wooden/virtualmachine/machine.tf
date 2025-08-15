data "azurerm_subnet" "subnetdata" {
  name                 = var.subnetname
  virtual_network_name = var.vnetname
  resource_group_name  = var.rg_name
}

data "azurerm_public_ip" "publicdata" {
  name                = var.pip
  resource_group_name = var.rg_name
}



resource "azurerm_network_interface" "lastnic" {
  name                = var.network_interface_name
  location            = var.rg_location
  resource_group_name = var.rg_name

  ip_configuration {
    public_ip_address_id = data.azurerm_public_ip.publicdata.id
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnetdata.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "lastvm" {
  name                = var.machine
  resource_group_name = var.rg_name
  location            = var.rg_location
  size = var.size
  admin_username      = var.admin_username
  admin_password =var.admin_password
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.lastnic.id,
  ]



  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = "latest"
  
  }
  custom_data = var.install_nginx ? base64encode(<<EOF
#!/bin/bash
apt-get update
apt-get install -y nginx
systemctl enable nginx
systemctl start nginx
EOF
  ) : null

}

  
