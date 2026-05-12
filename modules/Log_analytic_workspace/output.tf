output "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.id
}

output "log_analytics_workspace_name" {
  description = "The name of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.name
}

output "log_analytics_workspace_primary_key" {
  description = "The primary shared access key for the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.primary_shared_key
  sensitive   = true
}

output "log_analytics_workspace_secondary_key" {
  description = "The secondary shared access key for the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.secondary_shared_key
  sensitive   = true
}

output "log_analytics_workspace_key" {
  description = "The 'key' value used to connect to the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.primary_shared_key
  sensitive   = true
}

output "log_analytics_workspace_workspace_id" {
  description = "The Workspace (or Customer) ID for the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.workspace_id
  sensitive   = true
}

output "log_analytics_workspace_location" {
  description = "The location of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.location
}

output "log_analytics_workspace_sku" {
  description = "The SKU of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.sku
}

output "log_analytics_workspace_retention_in_days" {
  description = "The retention period in days for the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.retention_in_days
}

output "resource_group_name" {
  description = "The name of the resource group where the Log Analytics Workspace is created."
  value       = azurerm_log_analytics_workspace.this.resource_group_name
}
