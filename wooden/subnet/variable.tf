variable "subnet" {
  
}
variable "rg_name" {
  description = "The name of the resource group where the subnet will be created."
}
variable "vnetname" {
  description = "The name of the virtual network where the subnet will be created."
}
variable "address_prefixes" {
  description = "The address prefixes for the subnet."
  type        = list(string)
}