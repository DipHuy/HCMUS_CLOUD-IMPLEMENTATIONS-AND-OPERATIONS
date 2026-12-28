output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "public_subnet_ids" {
  value = [azurerm_subnet.public.id]
}

output "private_subnet_ids" {
  value = [azurerm_subnet.private.id]
}

output "db_subnet_ids" {
  value = [azurerm_subnet.db.id]
}

output "lb_nsg_id" {
  value = azurerm_network_security_group.lb.id
}

output "app_nsg_id" {
  value = azurerm_network_security_group.app.id
}

output "db_nsg_id" {
  value = azurerm_network_security_group.db.id
}

output "private_dns_zone_id" { 
  value = azurerm_private_dns_zone.postgres.id 
}


output "cache_nsg_id" {
  value = azurerm_network_security_group.cache.id
}
