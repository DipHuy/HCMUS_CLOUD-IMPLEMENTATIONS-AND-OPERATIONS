# Resource Group for the project
resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.azure_location

  tags = {
    Project = var.project_name
    Env     = "student-azure"
  }
}

module "vnet" {
  source             = "./modules/vnet"
  project_name       = var.project_name
  location           = var.azure_location
  resource_group_name = azurerm_resource_group.this.name
}

