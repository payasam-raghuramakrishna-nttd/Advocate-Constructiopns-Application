output "key_vault_id" {
  description = "The ID of the Key Vault."
  value       = azurerm_key_vault.this.id
}

output "key_vault_name" {
  description = "The name of the Key Vault."
  value       = azurerm_key_vault.this.name
}

output "key_vault_uri" {
  description = "The URI of the Key Vault, used as base URL for performing operations on keys and secrets contained in the vault."
  value       = azurerm_key_vault.this.vault_uri
}

output "key_vault_location" {
  description = "The location of the Key Vault."
  value       = azurerm_key_vault.this.location
}

output "resource_group_name" {
  description = "The name of the resource group where the Key Vault is created."
  value       = azurerm_key_vault.this.resource_group_name
}

output "key_vault_sku_name" {
  description = "The SKU name of the Key Vault."
  value       = azurerm_key_vault.this.sku_name
}

output "key_vault_tenant_id" {
  description = "The tenant ID of the Key Vault."
  value       = azurerm_key_vault.this.tenant_id
}
