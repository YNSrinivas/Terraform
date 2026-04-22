output "key_vault_name" {
  value = azurerm_key_vault.kv.name
}

output "key_vault_id" {
  value = azurerm_key_vault.kv.id
}

output "role_assignment_id" {
  value = azurerm_role_assignment.kv_access.id
}