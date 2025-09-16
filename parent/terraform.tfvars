rg-name = {
  rg1 = {
    name     = "shahed-rg"
    location = "centralindia"
  }
}
vnets = {
  vnet1 = {
    name                = "shahed-vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "centralindia"
    resource_group_name = "shahed-rg"
  }
}
subnets = {
  subnet1 = {
    name                 = "shahed-subnet-fe"
    resource_group_name  = "shahed-rg"
    virtual_network_name = "shahed-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  },
  subnet2 = {
    name                 = "shahed-subnet-be"
    resource_group_name  = "shahed-rg"
    virtual_network_name = "shahed-vnet"
    address_prefixes     = ["10.0.2.0/24"]
  },
  subnet3 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "shahed-rg"
    virtual_network_name = "shahed-vnet"
    address_prefixes     = ["10.0.3.0/27"]
  }
}

nsgs = {
  nsg1 = {
    name                = "shahed-nsg-fe"
    location            = "centralindia"
    resource_group_name = "shahed-rg"
  }
  nsg2 = {
    name                = "shahed-nsg-be"
    location            = "centralindia"
    resource_group_name = "shahed-rg"
  },
}
public_ips = {
  ip1 = {
    name                = "shahed-pipip"
    location            = "centralindia"
    allocation_method   = "Static"
    resource_group_name = "shahed-rg"
  }
}


# ✅ This closes the public_ips block

shahed_nic = {
  "nic1" = {
    name                = "shahed-nic-fe"
    location            = "centralindia"
    resource_group_name = "shahed-rg"
    subnet_key          = "vm1"
    nic_key             = "nic1"
  },
  "nic2" = {
    name                = "shahed-nic-be"
    location            = "centralindia"
    resource_group_name = "shahed-rg"
    subnet_key          = "vm2"
    nic_key             = "nic2"
  }
}


shahed_vm = {
  "vm1" = {
    name                = "shahed-vm-fe"
    location            = "centralindia"
    size                = "Standard_B1s"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd123!"
    resource_group_name = "shahed-rg"
    subnet_key          = "vm1"
    nic_key             = "nic1"
  },
  "vm2" = {
    name                = "shahed-vm-be"
    location            = "centralindia"
    size                = "Standard_B1s"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd123!"
    resource_group_name = "shahed-rg"
    subnet_key          = "vm2"
    nic_key             = "nic2"
  }
}

vmdata = {
  "vm1" = {
    name                 = "shahed-subnet-fe"
    virtual_network_name = "shahed-vnet"
    resource_group_name  = "shahed-rg"
  }
  "vm2" = {
    name                 = "shahed-subnet-be"
    virtual_network_name = "shahed-vnet"
    resource_group_name  = "shahed-rg"
  }
}
association_relation = {
  "assoc1" = {
    nic_name = "shahed-nic-fe"
    nic_rg   = "shahed-rg"
    nsg_name = "shahed-nsg-fe"
    nsg_rg   = "shahed-rg"
  }
  "assoc2" = {
    nic_name = "shahed-nic-be"
    nic_rg   = "shahed-rg"
    nsg_name = "shahed-nsg-be"
    nsg_rg   = "shahed-rg"
  }
}


mssqlserver = {
  mssqlserver1 = {
    name                = "shahed-sqlserver"
    resource_group_name = "shahed-rg"
    location            = "centralindia"
    version             = "12.0"

  }

}
mssqldatabase = {
  mssqldatabase1 = {
    name         = "shahedsqldatabse"
    collation    = "SQL_Latin1_General_CP1_CI_AS"
    license_type = "LicenseIncluded"
    max_size_gb  = 2
    sku_name     = "S0"
    enclave_type = "VBS"
  }
}
bastion = {
  "bastion1" = {
    bastion_name        = "shahed-bastion-1"
    location            = "centralindia"
    resource_group_name = "shahed-rg"
    subnet_name         = "AzureBastionSubnet"
    vnet_name           = "shahed-vnet"
    public_ip_name      = "shahed-pipip"
  }
}

# "bastion2" = {
#   bastion_name   = "shahed-bastion-2"
#   location       = "westus"
#   rg_name        = "rg-bastion-2"
#   subnet_name    = "AzureBastionSubnet"
#   vnet_name      = "vnet-2"
#   public_ip_name = "bastion-ip-2"



