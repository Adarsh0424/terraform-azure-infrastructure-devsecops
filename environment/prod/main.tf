module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups

}
module "virtual_networks" {
  source           = "../../modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
  depends_on       = [module.resource_groups]
}
module "subnets" {
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
  depends_on = [module.virtual_networks]
}

module "public_ip" {
  source     = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
  depends_on = [module.resource_groups]
}
module "vms" {
  source     = "../../modules/azurerm_virtual_machine"
  vms        = var.vms
  nics = var.nics
  depends_on = [module.subnets, module.public_ip]
}

