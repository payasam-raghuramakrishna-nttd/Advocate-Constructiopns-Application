output "app_service_plan_id" {
  description = "The ID of the created App Service Plan."
  value       = azurerm_service_plan.this.id
}

output "app_service_plan_name" {
  description = "The name of the created App Service Plan."
  value       = azurerm_service_plan.this.name
}

output "app_service_plan_location" {
  description = "The location of the created App Service Plan."
  value       = azurerm_service_plan.this.location
}

output "app_service_plan_kind" {
  description = "The kind of the created App Service Plan."
  value       = azurerm_service_plan.this.kind
}

output "app_service_plan_reserved" {
  description = "Whether the App Service Plan is reserved for Linux or Windows."
  value       = azurerm_service_plan.this.reserved
}

output "app_service_plan_maximum_elastic_worker_count" {
  description = "The maximum number of total workers allowed for an Elastic premium App Service Plan."
  value       = azurerm_service_plan.this.maximum_elastic_worker_count
}

output "resource_group_name" {
  description = "The resource group name where the App Service Plan is created."
  value       = azurerm_service_plan.this.resource_group_name
}
