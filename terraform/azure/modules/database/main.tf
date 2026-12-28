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
  # administrator_login_password = var.db_password

  tags = {
    Name = "${var.project_name}-PostgreSQL"
  }
}
