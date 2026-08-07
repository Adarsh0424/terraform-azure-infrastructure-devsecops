variable "nics" {
  type = map(object({
    nic_name             = string
    nic_rg_name          = string
    nic_location         = string
    subnet_name          = string
    virtual_network_name = string
    pip_name             = string
  }))
}
variable "vms" {
  type = map(object({
    name                = string
  resource_group_name = string
  location            = string
  size               = string
  admin_username      = string
  admin_password = string
  disable_password_authentication = string
  caching              = string
  storage_account_type = string
  publisher = string
    offer     = string
    sku       = string
    version   = string
  }))
  
}