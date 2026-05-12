output "resource_group_id" {
  description = "The ID of the created Azure Resource Group."
  value       = module.resource_group.resource_group_id
}

output "resource_group_name" {
  description = "The name of the created Azure Resource Group."
  value       = module.resource_group.resource_group_name
}

output "resource_group_location" {
  description = "The location of the created Azure Resource Group."
  value       = module.resource_group.resource_group_location
}

output "waf_policy_id" {
  description = "The ID of the Web Application Firewall Policy."
  value       = module.waf_policy.waf_policy_id
}

output "application_gateway_id" {
  description = "The ID of the Application Gateway."
  value       = module.app_gateway.application_gateway_id
}

output "application_gateway_name" {
  description = "The name of the Application Gateway."
  value       = module.app_gateway.application_gateway_name
}

output "public_ip_address" {
  description = "The public IP address of the Application Gateway."
  value       = module.app_gateway.public_ip_address
}

output "public_ip_id" {
  description = "The ID of the public IP address."
  value       = module.app_gateway.public_ip_id
}

output "app_service_plan_id" {
  description = "The ID of the created App Service Plan."
  value       = module.app_service_plan.app_service_plan_id
}

output "app_service_plan_name" {
  description = "The name of the created App Service Plan."
  value       = module.app_service_plan.app_service_plan_name
}

output "app_service_plan_location" {
  description = "The location of the created App Service Plan."
  value       = module.app_service_plan.app_service_plan_location
}

output "app_service_plan_kind" {
  description = "The kind of the created App Service Plan."
  value       = module.app_service_plan.app_service_plan_kind
}

output "app_service_plan_reserved" {
  description = "Whether the App Service Plan is reserved for Linux or Windows."
  value       = module.app_service_plan.app_service_plan_reserved
}

output "app_service_plan_maximum_elastic_worker_count" {
  description = "The maximum number of total workers allowed for an Elastic premium App Service Plan."
  value       = module.app_service_plan.app_service_plan_maximum_elastic_worker_count
}

output "key_vault_id" {
  description = "The ID of the Key Vault."
  value       = module.key_vault.key_vault_id
}

output "key_vault_name" {
  description = "The name of the Key Vault."
  value       = module.key_vault.key_vault_name
}

output "key_vault_uri" {
  description = "The URI of the Key Vault, used as base URL for performing operations on keys and secrets."
  value       = module.key_vault.key_vault_uri
}

output "key_vault_location" {
  description = "The location of the Key Vault."
  value       = module.key_vault.key_vault_location
}

output "key_vault_sku_name" {
  description = "The SKU name of the Key Vault."
  value       = module.key_vault.key_vault_sku_name
}

output "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace."
  value       = module.log_analytics_workspace.log_analytics_workspace_id
}

output "log_analytics_workspace_name" {
  description = "The name of the Log Analytics Workspace."
  value       = module.log_analytics_workspace.log_analytics_workspace_name
}

output "log_analytics_workspace_workspace_id" {
  description = "The Workspace ID for the Log Analytics Workspace."
  value       = module.log_analytics_workspace.log_analytics_workspace_workspace_id
  sensitive   = true
}

output "log_analytics_workspace_primary_key" {
  description = "The primary shared access key for the Log Analytics Workspace."
  value       = module.log_analytics_workspace.log_analytics_workspace_primary_key
  sensitive   = true
}

output "log_analytics_workspace_location" {
  description = "The location of the Log Analytics Workspace."
  value       = module.log_analytics_workspace.log_analytics_workspace_location
}

output "log_analytics_workspace_sku" {
  description = "The SKU of the Log Analytics Workspace."
  value       = module.log_analytics_workspace.log_analytics_workspace_sku
}

output "log_analytics_workspace_retention_in_days" {
  description = "The retention period in days for the Log Analytics Workspace."
  value       = module.log_analytics_workspace.log_analytics_workspace_retention_in_days
}
