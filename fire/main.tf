module "resourcegroup" {
    source      = "../wooden/resourcegroup"
    rg_name     = "avatarrg"
    rg_location = "centralus"
}
module "virtualnetwork" {
    depends_on = [ module.resourcegroup ]
    source = "../wooden/virtualnetwork"
    vnetname = "avatarvnet" 
    rg_name = "avatarrg"
    rg_location = "centralus"
    address_space = ["10.0.0.0/16"]
}
module "subnet1" {
    depends_on = [ module.virtualnetwork ]
    source = "../wooden/subnet"
    subnet = "avatarfrontendsubnet"
    vnetname = "avatarvnet"
    rg_name = "avatarrg"
    address_prefixes = ["10.0.1.0/24"]
}
module "subnet2" {
    depends_on = [ module.virtualnetwork ]
    source = "../wooden/subnet"
    subnet = "avatarbackendsubnet"
    vnetname = "avatarvnet"
    rg_name = "avatarrg"
    address_prefixes = ["10.0.2.0/24"]
}
module "mssqlserver" {
    depends_on = [ module.resourcegroup ]
    source = "../wooden/sqlserver"
    sqlservername = "avatarsqlserver"
    rg_name = "avatarrg"
    rg_location = "centralus"
    admin_login = "aman123"
    admin_password = "Greendragon#25" # Ensure this meets Azure's password requirements
}
module "sqldatabase" {
  depends_on    = [ module.mssqlserver ]
  source        = "../wooden/sqldatabase"
  databasename  = "avatardb"
#  sqlserverid = "/subscriptions/3a734 e32-021d-4243-89ff-c3495e6aa4da/resourceGroups/avatarrg/providers/Microsoft.Sql/servers/avatarsqlserver"
    sqlserveraman = "avatarsqlserver"
    rg_name       = "avatarrg"
}


module "pip" {
    depends_on = [ module.resourcegroup ]
    source = "../wooden/publicip"
    pip = "avatarpublicip"
    rg_name = "avatarrg"
    rg_location = "centralus"
    allocation_method = "Static"
  
}
module "pip1" {
    depends_on = [ module.resourcegroup ]
    source = "../wooden/publicip"
    pip = "avatarpublicip1"
    rg_name = "avatarrg"
    rg_location = "centralus"
    allocation_method = "Static"
    
  
}


module "machine2" {
    depends_on = [ module.resourcegroup, module.subnet2]
    source = "../wooden/virtualmachine"
    network_interface_name = "avatarvmnic2"
    rg_name = "avatarrg"
    rg_location = "centralus"
    machine = "avatarvm2"
    admin_username = "aman123"
    admin_password = "Greendragon#25" # Ensure this meets Azure's password requirements
    subnetname = "avatarbackendsubnet"
    vnetname = "avatarvnet"
    pip = "avatarpublicip1"
    # subnetid = "/subscriptions/3a734e32-021d-4243-89ff-c3495e6aa4da/resourceGroups/avatarrg/providers/Microsoft.Network/virtualNetworks/avatarvnet/subnets/avatarfrontendsubnet"
    publisher = "Canonical"
    offer = "0001-com-ubuntu-server-focal"
    sku = "20_04-lts"
   
    size = "Standard_D2s_v3"
     install_nginx = false
    
  
}
module "machine1" {
    depends_on = [ module.resourcegroup, module.subnet1]
    source = "../wooden/virtualmachine"
    network_interface_name = "avatarvmnic1"
    rg_name = "avatarrg"
    rg_location = "centralus"
    machine = "avatarvm1"
    admin_username = "aman1234"
    admin_password = "Greendragon#25" # Ensure this meets Azure's password requirements
    subnetname = "avatarfrontendsubnet"
    vnetname = "avatarvnet"
    pip = "avatarpublicip"
    # subnetid = "/subscriptions/3a734e32-021d-4243-89ff-c3495e6aa4da/resourceGroups/avatarrg/providers/Microsoft.Network/virtualNetworks/avatarvnet/subnets/avatarbackendsubnet"
    publisher = "Canonical"
    offer = "0001-com-ubuntu-server-jammy"
    sku = "22_04-lts-gen2"
    size = "Standard_D2s_v3"
    install_nginx = true
   
  
}