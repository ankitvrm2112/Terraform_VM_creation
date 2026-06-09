module "resource_group" {
  source = "./modules/resource_group"

  resource_group_name = var.resource_group_name
  location            = var.location
}

module "vnet" {
  source = "./modules/Vnet"

  vnet_name           = var.virtual_network_name
  location            = var.location
  resource_group_name = module.resource_group.name
  address_space       = var.address_space
}

module "subnet" {
  source = "./modules/Subnet"

  for_each = var.subnets

  subnet_name             = each.key
  subnet_address_prefixes = each.value.subnet_address_prefixes
  virtual_network_name    = module.vnet.virtual_network_name
  resource_group_name     = module.resource_group.name
}

module "nsg" {
  source = "./modules/Nsg"

  for_each = var.vms

  nsg_name            = "${each.key}-nsg"
  location            = var.location
  resource_group_name = module.resource_group.name
}

module "nic" {
  source = "./modules/NIC"

  for_each = var.vms

  nic_name            = "${each.key}-nic"
  location            = var.location
  resource_group_name = module.resource_group.name
  subnet_id           = module.subnet[each.value.subnet_name].subnet_id
  public_ip_required  = each.value.public_ip_required
  private_ip          = each.value.private_ip
  nsg_id              = module.nsg[each.key].nsg_id
}

module "vm" {
  source              = "./modules/VM"
  for_each            = var.vms
  vm_name             = each.key
  location            = var.location
  resource_group_name = module.resource_group.name
  vm_size             = each.value.vm_size
  nic_id              = module.nic[each.key].nic_id
}