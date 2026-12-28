# Random suffix PostgreSQL server name
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Azure Database for PostgreSQL Flexible Server
resource "azurerm_postgresql_flexible_server" "this" {
  name                         = "${lower(var.project_name)}-db-${random_string.suffix.result}"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  administrator_login          = var.db_username

  # Password for Azure to manage automatically via Secret/Environment; not stored in state
  administrator_password        = var.db_password
  delegated_subnet_id           = var.db_subnet_ids[0]
  version                       = "15"
  storage_mb                    = 32768
  sku_name                      = "B_Standard_B1ms"
  private_dns_zone_id           = var.postgresql_private_dns_zone_id
  public_network_access_enabled = false

  tags = {
    Name = "${var.project_name}-PostgreSQL"
  }
}
