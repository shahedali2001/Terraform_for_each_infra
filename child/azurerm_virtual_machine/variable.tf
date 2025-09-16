
variable "shahed_nic" {
  description = "NIC definitions"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    nic_key             = string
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

variable "vmdata" {
  description = "Subnet and VNet info for each VM"
  type = map(object({
    name                 = string
    virtual_network_name = string
    resource_group_name  = string
  }))
}

