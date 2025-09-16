variable "shahed_nic" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "subnet_name" {
  type = string
}

variable "virtual_network_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}
