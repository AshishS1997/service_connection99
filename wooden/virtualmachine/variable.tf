variable "network_interface_name" {
  
}
variable "rg_location" {
  
}
variable "rg_name" {
  
}
variable "machine" {
  
}
variable "admin_username" {
  description = "The administrator username for the virtual machine."
  type        = string
}
variable "admin_password" {
  
}
variable "subnetname" {
  
}
variable "vnetname" {
  
}
variable "pip" {
  description = "The name of the public IP address."
  type        = string
}
# variable "subnetid" {
  
# }
variable "publisher" {
  
}
variable "offer" {
  
}

variable "sku" {
  
}
 variable "size" {
  description = "The size of the virtual machine."
  type        = string
  # Default size, can be overridden
   
 }
 variable "install_nginx" {
  description = "Whether to install nginx"
  type        = bool
  default     = false
}
