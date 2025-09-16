variable "public_ips" {
  description = "Map of public IP configurations"
  type = map(object({
    name                = string
    location            = string
    allocation_method   = string
    resource_group_name = string
  }))
}