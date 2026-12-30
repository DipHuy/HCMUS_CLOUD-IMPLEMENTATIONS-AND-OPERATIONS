variable "project_name"        { type = string }
variable "location"            { type = string }
variable "resource_group_name" { type = string }
variable "postgresql_private_dns_zone_id" { type = string }
variable "db_subnet_ids"       { type = list(string) }

variable "sku_name" {
  type    = string
  default = "B_Standard_B1ms"
}
variable storage_mb {
  type    = number
  default = 32768
}
variable version {
  type    = string
  default = "18"
}
variable "db_name"             { default = "ecommerce" }
variable "db_username"         { default = "dbadmin" }
variable "db_password" {
  type        = string
  default     = "YourSecurePassword123"
  sensitive   = true
}
