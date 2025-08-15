variable "pip" {
  
}
variable "rg_name" {
  description = "The name of the resource group where the public IP will be created."
}
variable "rg_location" {
  description = "The location of the resource group where the public IP will be created."
}
variable "allocation_method" {
  description = "The allocation method for the public IP address. Can be 'Static' or 'Dynamic'."
  default     = "Static"
}