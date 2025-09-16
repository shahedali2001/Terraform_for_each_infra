data "azurerm_subnet" "shahedsb_vm" {
  for_each = var.vmdata

  name                 = each.value.name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}
