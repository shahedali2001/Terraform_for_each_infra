resource "azurerm_resource_group" "shahed_rg" {
    for_each = var.rg-name
  name     = each.value.name
  location = each.value.location
}