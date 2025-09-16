variable "rg-name" {
  description = "Map of resource group definitions"
  type = map(object({
    name     = string
    location = string
  }))
}
variable "vnets" {
  description = "Map of virtual network configurations"
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
  }))
}
variable "nsgs" {
  description = "Map of Network Security Groups"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}
variable "public_ips" {
  description = "Map of Public IP configurations"
  type = map(object({
    name                = string
    location            = string
    allocation_method   = string
    resource_group_name = string
  }))
}
variable "subnets" {
  description = "Map of subnet configurations"
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}
variable "vmdata" {
  description = "Subnet and VNet info for each VM"
  type = map(object({
    name                 = string
    virtual_network_name = string
    resource_group_name  = string
  }))
}
variable "shahed_vm" {
  description = "VM definitions"
  type = map(object({
    name                = string
    location            = string
    size                = string
    admin_username      = string
    admin_password      = string
    resource_group_name = string
    subnet_key          = string
    nic_key             = string
  }))
}
variable "shahed_nic" {
  description = "shahed_nic definitions"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    nic_key             = string
  }))
}
variable "mssqlserver" {
  description = "Map of MSSQL Server configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    version             = string
  }))
}
variable "mssqldatabase" {
  description = "Map of MSSQL Database configurations"
  type = map(object({
    name         = string
    collation    = string
    license_type = string
    max_size_gb  = number
    sku_name     = string
    enclave_type = string
  }))
}

variable "association_relation" {
  description = "Map of NIC and NSG names with their resource groups"
  type = map(object({
    nic_name = string
    nic_rg   = string
    nsg_name = string
    nsg_rg   = string
  }))
}
variable "bastion" {
  description = "Map of Bastion Host configurations"
  type = map(object({
    bastion_name   = string
    location       = string
    resource_group_name       = string
    subnet_name    = string
    vnet_name      = string
    public_ip_name = string
  }))
}




