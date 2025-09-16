variable "mssqlserver" {
  description = "Map of MSSQL Server configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    version             = string
  }))
}
variable "mssqldatabase" {}
  

  
