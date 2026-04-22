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