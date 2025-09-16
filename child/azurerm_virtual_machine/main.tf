data "azurerm_subnet" "shahedsb" {
  for_each = var.vmdata

  name                 = each.value.name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

resource "azurerm_network_interface" "shahed_nic" {
  for_each = var.shahed_nic

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.shahedsb_vm[each.value.subnet_key].id
    private_ip_address_allocation = "Dynamic"
  }
}                                     


resource "azurerm_linux_virtual_machine" "shahedvm" {
  for_each = var.shahed_vm

  name                = each.value.name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password
  resource_group_name = each.value.resource_group_name

  network_interface_ids = [
    azurerm_network_interface.shahed_nic[each.value.nic_key].id
  ]

  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
