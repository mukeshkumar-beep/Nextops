module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "storage_account" {
  source           = "../../modules/azurerm_storage_account"
  storage_accounts = var.strg
  depends_on       = [module.resource_group]
}

module "storage_container" {
  source     = "../../modules/azurerm_storage_container"
  containers = var.containers
  depends_on = [module.storage_account]
}

module "virtual_network" {
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
  depends_on = [module.resource_group]
}

module "subnet" {
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
  depends_on = [module.virtual_network]
}

module "public_ip" {
  source     = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
  depends_on = [module.resource_group]
}

module "nic" {
  source  = "../../modules/azurerm_nic"
  nics    = var.nics
  subnets = var.subnets
  depends_on = [
    module.subnet
  ]
}

module "nsg" {
  source     = "../../modules/azurerm_nsg"
  nsgs       = var.nsgs
  depends_on = [module.resource_group]
}

module "nic_nsg_association" {
  source       = "../../modules/azurerm_nic_nsg_association"
  associations = var.nic_nsg_associations
  nics         = var.nics
  nsgs         = var.nsgs
  depends_on   = [module.nic, module.nsg]
}

module "virtual_machine" {
  source         = "../../modules/azurerm_virtual_machine"
  linux_vms      = var.linux_vms
  nics           = var.nics
  admin_password = var.admin_password
  depends_on     = [module.nic]
}
                                                                                                                                                                                                 