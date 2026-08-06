data "azurerm_key_vault" "existing" {
  name                = var.ExistingKeyVault
  resource_group_name = var.ExistingRG
}

data "azurerm_key_vault_secret" "vm_password" {
  name         = "vmpassword"
  key_vault_id = data.azurerm_key_vault.existing.id
}