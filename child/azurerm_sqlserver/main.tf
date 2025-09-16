resource "azurerm_mssql_server" "name" {
    for_each = var.mssqlserver
  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  location                     = each.value.location
  version                      = each.value.version
  administrator_login          = "azureuser"
  administrator_login_password = "Password@12345"
 }