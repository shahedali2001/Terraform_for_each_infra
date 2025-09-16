data "azurerm_public_ip" "bastion_ip" {
  for_each = var.public_ips

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_subnet" "bastion_subnet" {
  for_each = var.bastion

  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
}

resource "azurerm_bastion_host" "shahed_bastion" {
  for_each = var.bastion

  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = "Standard"

  ip_configuration {
    name      = "bastion-ip-config"
    subnet_id = data.azurerm_subnet.bastion_subnet[each.key].id

    public_ip_address_id = lookup(
      { for k, v in data.azurerm_public_ip.bastion_ip : v.name => v.id },
      each.value.public_ip_name
    )
  }
}