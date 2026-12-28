variable "project_name" {
  type        = string
  default     = "Project01"
}

variable "JWT_SECRET" {
  type        = string
  sensitive   = true
  default     = "22127475"
  description = "JWT secret for backend"
}

variable "azure_location" {
  type        = string
  default     = "southeastasia"
}

variable "resource_group_name" {
  type        = string
  default     = "rg-hcmus-azure"
  description = "Resource Group contain project resources"
}

variable "azure_subscription_id" {
  type        = string
  default     = ""
  description = "Azure Subscription ID"
}

