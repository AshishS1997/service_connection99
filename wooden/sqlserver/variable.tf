variable "sqlservername" {
  description = "The name of the SQL Server instance."
  type        = string
  
}
variable "rg_name" {
  description = "The name of the resource group where the SQL Server instance will be created."
  type        = string
  
}
variable "rg_location" {
  description = "The Azure region where the resource group is located."
  type        = string
  
}
variable "admin_login" {
  description = "The administrator login for the SQL Server instance."
  type        = string
  
}
variable "admin_password" {
  description = "The password for the SQL Server administrator login."
  type        = string
  sensitive   = true
}