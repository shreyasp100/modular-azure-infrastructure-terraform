resource "azurerm_mssql_server" "sql" {
  name                = "sql-${var.environment}-example"
  resource_group_name = var.resource_group_name
  location            = var.location

  version = "12.0"

  administrator_login = "sqladmin"

  administrator_login_password = var.sql_admin_password

  minimum_tls_version = "1.2"
}