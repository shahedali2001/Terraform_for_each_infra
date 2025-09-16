module "resource_group" {
  source  = "../child/azurerm_resource_group"
  rg-name = var.rg-name
}
module "azurerm_virtual_network" {
  source     = "../child/azurerm_virtual_network"
  vnet       = var.vnets
  depends_on = [var.rg-name]

}
module "azurerm_nsg" {
  source     = "../child/azurerm_nsg"
  nsg        = var.nsgs
  depends_on = [module.azurerm_virtual_network, module.azurerm_subnet]

}
module "azurerm_public_ip" {
  source     = "../child/azurerm_publicip"
  public_ips = var.public_ips
  depends_on = [module.resource_group]
}

module "azurerm_subnet" {
  source     = "../child/azurerm_subnet"
  subnets    = var.subnets
  depends_on = [module.azurerm_virtual_network]
}

module "azurerm_virtual_machine" {
  source     = "../child/azurerm_virtual_machine"
  shahed_nic = var.shahed_nic
  shahed_vm  = var.shahed_vm
  vmdata     = var.vmdata

  depends_on = [
    module.azurerm_virtual_network,
    module.azurerm_subnet
  ]
}
module "nic_nsg_association" {
  source               = "../child/azurerm_vm_relationship"
  association_relation = var.association_relation
  depends_on           = [module.azurerm_subnet, module.azurerm_nsg, module.azurerm_virtual_machine]
}

module "azurerm_mssqlserver" {
  source      = "../child/azurerm_sqlserver"
  mssqlserver = var.mssqlserver
  depends_on  = [module.resource_group]

}
module "azurem_mssqldatabase" {
  source        = "../child/azurerm_sqldata"
  mssqldatabase = var.mssqldatabase
  mssqlserver   = var.mssqlserver
  depends_on    = [module.azurerm_mssqlserver]

}

module "bastion_host" {
  source     = "../child/azure_bastion"
  bastion    = var.bastion
  public_ips = var.public_ips
  depends_on = [module.resource_group, module.azurerm_virtual_machine]
}

