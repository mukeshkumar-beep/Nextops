rgs = {
  rg1 = {
    name     = "doll"
    location = "Central India"
  }
}

strg = {
  strg1 = {
    name                     = "strgaccdev04"
    location                 = "Central India"
    resource_group_name      = "doll"
    account_tier             = "Standard"
    account_replication_type = "GRS"
  }
}

containers = {
  ctnr1 = {
    name                  = "ctnr-dev-04"
    storage_account_name  = "strgaccdev04"
    resource_group_name   = "doll"
    container_access_type = "private"
  }
}

vnets = {
  vnet1 = {
    name                = "vnet-dev-04"
    location            = "Central India"
    resource_group_name = "doll"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "vnet-dev-05"
    location            = "Central India"
    resource_group_name = "doll"
    address_space       = ["10.1.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "subnet4"
    resource_group_name  = "doll"
    virtual_network_name = "vnet-dev-04"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "subnet5"
    resource_group_name  = "doll"
    virtual_network_name = "vnet-dev-04"
    address_prefixes     = ["10.0.3.0/24"]
  }
  subnet3 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "doll"
    virtual_network_name = "vnet-dev-04"
    address_prefixes     = ["10.0.2.0/24"]
  }
}

public_ips = {
  pip1 = {
    name                = "BastionIp"
    resource_group_name = "doll"
    location            = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  pip2 = {
    name                = "LoadBalancerIp"
    resource_group_name = "doll"
    location            = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nics = {
  nic1 = {
    name                = "NetworkInterfaceCard1"
    location            = "Central India"
    resource_group_name = "doll"
    subnet_key          = "subnet1"
    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }
  }
  nic2 = {
    name                = "NetworkInterfaceCard2"
    location            = "Central India"
    resource_group_name = "doll"
    subnet_key          = "subnet1"
    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }
  }
}

nsgs = {
  nsg1 = {
    name                = "NetworkSecurityGroup1"
    location            = "Central India"
    resource_group_name = "doll"
    security_rule = {
      name                       = "SSH_HTTP"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["22", "80"]
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
  nsg2 = {
    name                = "NetworkSecurityGroup2"
    location            = "Central India"
    resource_group_name = "doll"
    security_rule = {
      name                       = "SSH_HTTP"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["22", "80"]
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}

nic_nsg_associations = {
  asso1 = {
    nic_key = "nic1"
    nsg_key = "nsg1"
  }
  asso2 = {
    nic_key = "nic2"
    nsg_key = "nsg2"
  }
}

linux_vms = {
  vm1 = {
    name                            = "Linux-VM-01"
    resource_group_name             = "doll"
    location                        = "Central India"
    size                            = "Standard_D2s_v3"
    admin_username                  = "devopsadmin"
    disable_password_authentication = false
    custom_data                     = <<-CLOUD_CONFIG
      #cloud-config
      package_update: true
      packages:
        - nginx
      runcmd:
        - systemctl enable --now nginx
    CLOUD_CONFIG
    nic_key                         = "nic1"
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
  vm2 = {
    name                            = "Linux-VM-02"
    resource_group_name             = "doll"
    location                        = "Central India"
    size                            = "Standard_D2s_v3"
    admin_username                  = "devopsadmin"
    disable_password_authentication = false
    custom_data                     = <<-CLOUD_CONFIG
      #cloud-config
      package_update: true
      packages:
        - nginx
      runcmd:
        - systemctl enable --now nginx
    CLOUD_CONFIG
    nic_key                         = "nic2"
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}
