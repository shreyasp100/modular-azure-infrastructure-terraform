output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "vnet_id" {
  value = module.network.vnet_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "nic_id" {
  value = module.compute.nic_id
}

output "load_balancer_id" {
  value = module.load_balancer.load_balancer_id
}

output "sql_server_id" {
  value = module.database.sql_server_id
}

output "key_vault_id" {
  value = module.security.key_vault_id
}