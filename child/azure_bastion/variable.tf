variable "public_ips" {
  description = "Map of Public IP configurations"
  type = map(object({
    name                = string
    location            = string
    allocation_method   = string
    resource_group_name = string
  }))
}
variable "bastion" {
  type = map(object({
    bastion_name       = string
    location           = string
    resource_group_name = string   # required
    subnet_name        = string
    vnet_name          = string
    public_ip_name     = string
  }))
}

