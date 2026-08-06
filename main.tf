/*
resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}
*/

resource "random_id" "suffix" {
  byte_length = 2  // for 4 numbers it works. for 6 numbers we need to use byte_length = 3
}

module "rg" {
  source = "./Modules/ResourceGroup"
  name     = "${var.environment}-${random_id.suffix.hex}-${var.rg_name}"
  location = var.location
}

module "kv" {
  source = "./Modules/Key_Vault"
  name         = "${var.environment}-${random_id.suffix.hex}-${var.kv_name}"
  location     = var.location
  rg_name      = module.rg.rg_name
  tenant_id    = var.tenant_id
  principal_id = var.principal_id
}

module "vnet" {
  source = "./Modules/VirtualNetwork"
  vnet_name = "${var.environment}-${random_id.suffix.hex}-${var.vnet_name}"
  location = var.location
  resource_group_name = module.rg.rg_name
  address_space = var.address_space
  subnet_name = var.subnet_name
  subnet_prefixes = var.subnet_prefixes
}

module "nic_count" {
  source              = "./Modules/NIC"
  count               = length(local.vm_count)
  nic_name            = "nic-${local.vm_count[count.index]}"
  location            = var.location
  resource_group_name = module.rg.rg_name
  subnet_id           = module.vnet.subnet_id
}

module "nic_each" {
  source              = "./Modules/NIC"
  for_each            = local.vm_each
  nic_name            = "nic-${each.key}"
  location            = var.location
  resource_group_name = module.rg.rg_name
  subnet_id           = module.vnet.subnet_id
}

module "vm_count" {
  source = "./Modules/VirtualMachine"
  count = length(local.vm_count)
  vm_name = local.vm_count[count.index]
  location = var.location
  resource_group_name = module.rg.rg_name
  admin_username = var.admin_username
  admin_password = data.azurerm_key_vault_secret.vm_password.value
  vm_size = "Standard_B2s"
  nic_id = module.nic_count[count.index].nic_id
}

module "vm_each" {
  source = "./Modules/VirtualMachine"
  for_each = local.vm_each
  vm_name = each.key
  vm_size = each.value
  location = var.location
  resource_group_name = module.rg.rg_name
  admin_username = var.admin_username
  admin_password = data.azurerm_key_vault_secret.vm_password.value
  nic_id = module.nic_each[each.key].nic_id
}