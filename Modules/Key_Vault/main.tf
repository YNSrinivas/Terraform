resource "azurerm_key_vault" "kv" {
  name                = var.name   # 👈 use directly
  location            = var.location
  resource_group_name = var.rg_name
  tenant_id           = var.tenant_id
  sku_name            = "standard"
}

resource "azurerm_role_assignment" "kv_access" {
  scope                = azurerm_key_vault.kv.id
  role_definition_name = "Reader"
  principal_id         = var.principal_id

  depends_on = [azurerm_key_vault.kv]
}