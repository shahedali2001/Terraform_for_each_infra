variable "association_relation" {
  description = "Map of NIC and NSG names with their resource groups"
  type = map(object({
    nic_name = string
    nic_rg   = string
    nsg_name = string
    nsg_rg   = string
  }))
}
