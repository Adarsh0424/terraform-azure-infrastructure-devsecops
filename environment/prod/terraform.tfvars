resource_groups = {
  rg1 = {
    name     = "prod-rg"
    location = "centralindia"
  }
}
virtual_networks = {
  vnet1 = {
    name                = "prod-vnet"
    resource_group_name = "prod-rg"
    location            = "centralindia"
    address_space       = ["10.0.0.0/16"]
  }
}
subnets = {
  subnet1 = {
    name                = "frontend-subnet"
    resource_group_name = "prod-rg"
    virtual_network_name = "prod-vnet"
    address_prefixes    = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                = "backend-subnet"
    resource_group_name = "prod-rg"
    virtual_network_name = "prod-vnet"
    address_prefixes    = ["10.0.2.0/24"]
  }
}
public_ips = {
  pip1 = {
    name                = "frontend-pip"
    resource_group_name = "prod-rg"
    location            = "centralindia"
    allocation_method   = "Static"
  }
  PIP2 = {
    name                = "backend-pip"
    resource_group_name = "prod-rg"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

nics = {
  vm1 = {
    nic_name             = "frontend-nic"
    nic_rg_name          = "prod-rg"
    nic_location         = "centralindia"
    subnet_name          = "frontend-subnet"
    virtual_network_name = "prod-vnet"
    pip_name             = "frontend-pip"
  }
  vm2 = {
    nic_name             = "backend-nic"
    nic_rg_name          = "prod-rg"
    nic_location         = "centralindia"
    subnet_name          = "backend-subnet"
    virtual_network_name = "prod-vnet"
    pip_name             = "backend-pip"
  }
}

vms = {
  vm1 = {
    name                 = "frontend-vm"
    resource_group_name  = "prod-rg"
    location             = "centralindia"
    size                 = "Standard_B2s_v2"
    admin_username       = "adminuser01"
    admin_password       = "Az#2026!Vm$Secure91"
    disable_password_authentication = false
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"
  }
  vm2 = {
    name                 = "backend-vm"
    resource_group_name  = "prod-rg"
    location             = "centralindia"
    size                 = "Standard_B2s_v2"
    admin_username       = "adminuser02"
    admin_password       = "Az#2026!Vm$Secure91"
    disable_password_authentication = false
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"
  }
}