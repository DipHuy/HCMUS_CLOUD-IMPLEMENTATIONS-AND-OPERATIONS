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
  source              = "./modules/vnet"
  project_name        = var.project_name
  location            = var.azure_location
  resource_group_name = azurerm_resource_group.this.name
}

module "database" {
  source                         = "./modules/database"
  project_name                   = var.project_name
  location                       = var.azure_location
  resource_group_name            = azurerm_resource_group.this.name
  db_name                        = "ecommerce"
  db_username                    = "dbadmin"
  db_password                    = var.db_password
  postgresql_private_dns_zone_id = module.vnet.private_dns_zone_id
  db_subnet_ids                  = module.vnet.db_subnet_ids
}

