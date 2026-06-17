module "resource_group" {
  source   = "../../modules/resource-group"
  name     = "rg-dev"
  location = var.location
}

module "vnet" {
  source              = "../../modules/vnet"
  name                = "vnet-dev"
  location            = var.location
  resource_group_name = module.resource_group.name
}

module "nic" {
  source              = "../../modules/nic"
  name                = "nic-dev"
  location            = var.location
  resource_group_name = module.resource_group.name
  subnet_id           = module.vnet.subnet_id
}

module "vm" {
  source              = "../../modules/vm"
  name                = "vm-dev"
  resource_group_name = module.resource_group.name
  location            = var.location
  size                = "Standard_B1s"
  nic_id              = module.nic.id
}