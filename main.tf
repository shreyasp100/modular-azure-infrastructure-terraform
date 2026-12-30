resource "azurerm_resource_group" "main" {
  name     = "rg-${var.environment}-terraform"
  location = var.location
}

module "network" {
  source = "./modules/network"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  environment         = var.environment
}

module "security" {
  source              = "./modules/security"
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  environment         = var.environment
  tenant_id           = var.tenant_id
}

module "compute" {
  source = "./modules/compute"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  subnet_id           = module.network.subnet_id
  admin_username      = var.admin_username
  environment         = var.environment
}

module "load_balancer" {
  source = "./modules/load-balancer"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  subnet_id           = module.network.subnet_id
  environment         = var.environment
}

module "database" {
  source              = "./modules/database"
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  environment         = var.environment
  sql_admin_password  = var.sql_admin_password
}