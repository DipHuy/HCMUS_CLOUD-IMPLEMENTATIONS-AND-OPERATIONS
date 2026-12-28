variable "project_name" {
  type        = string
  default     = "Project01"
}

variable "location" {
  type        = string
  default     = "southeastasia"
}

variable "resource_group_name" {
  type        = string
}

variable "vnet_address_space" {
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type        = string
  default     = "10.0.0.0/24"
}

variable "private_subnet_cidr" {
  type        = string
  default     = "10.0.1.0/24"
}

variable "db_subnet_cidr" {
  type        = string
  default     = "10.0.2.0/24"
}
