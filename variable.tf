variable "resource_group_name" {
  description = "Name of the Azure Resource Group to create."
  type        = string
}

variable "location" {
  description = "Azure location where the resource group will be created."
  type        = string
}

variable "tags" {
  description = "Tags to assign to the Azure Resource Group."
  type        = map(string)
  default     = {}
}

variable "waf_policy_name" {
  description = "Name of the Web Application Firewall Policy."
  type        = string
}

variable "waf_enabled" {
  description = "Is the Web Application Firewall enabled?"
  type        = bool
  default     = true
}

variable "waf_mode" {
  description = "The mode of the Web Application Firewall. Possible values are 'Detection' and 'Prevention'."
  type        = string
  default     = "Prevention"
}

variable "owasp_version" {
  description = "OWASP rule set version."
  type        = string
  default     = "3.2"
}

variable "app_gateway_name" {
  description = "Name of the Application Gateway."
  type        = string
}

variable "gateway_subnet_id" {
  description = "ID of the subnet where the Application Gateway will be deployed."
  type        = string
}

variable "public_ip_name" {
  description = "Name of the public IP address for the Application Gateway."
  type        = string
}

variable "sku_name" {
  description = "The name of the SKU to use for the Application Gateway."
  type        = string
  default     = "WAF_v2"
}

variable "sku_tier" {
  description = "The tier of the SKU to use for the Application Gateway."
  type        = string
  default     = "WAF_v2"
}

variable "sku_capacity" {
  description = "The capacity of the SKU to use for the Application Gateway."
  type        = number
  default     = 2
}

variable "availability_zones" {
  description = "A list of Availability Zones in which this Application Gateway should be located."
  type        = list(string)
  default     = ["1", "2"]
}

variable "ssl_certificate_id" {
  description = "The ID of the SSL certificate to use for HTTPS listener."
  type        = string
  default     = null
}

# App Service Plan Configuration Variables
variable "app_service_plan_name" {
  description = "Name of the App Service Plan."
  type        = string
}

variable "app_service_plan_os_type" {
  description = "The O/S type for the App Service Plan. Possible values are 'Windows', 'Linux' and 'WindowsContainer'."
  type        = string
  default     = "Windows"
}

variable "app_service_plan_sku_name" {
  description = "The SKU for the App Service Plan. Examples: B1, B2, B3, S1, S2, S3, P1V2, P2V2, P3V2, etc."
  type        = string
  default     = "B1"
}

variable "app_service_plan_sku_capacity" {
  description = "The number of workers associated with this App Service Plan."
  type        = number
  default     = 1
}

variable "app_service_plan_per_site_scaling_enabled" {
  description = "Should Per Site Scaling be enabled for this App Service Plan."
  type        = bool
  default     = false
}

# Key Vault Configuration Variables
variable "key_vault_name" {
  description = "Name of the Key Vault. Must be globally unique, 3-24 characters, and contain only alphanumeric and hyphens."
  type        = string
}

variable "tenant_id" {
  description = "The Azure Active Directory tenant ID that should be used for authenticating requests to the Key Vault."
  type        = string
}

variable "key_vault_sku_name" {
  description = "The Name of the SKU used for this Key Vault. Possible values are standard and premium."
  type        = string
  default     = "standard"
}

variable "key_vault_enabled_for_deployment" {
  description = "Boolean flag to specify whether Azure Virtual Machines are permitted to retrieve certificates stored as secrets from the key vault."
  type        = bool
  default     = true
}

variable "key_vault_enabled_for_disk_encryption" {
  description = "Boolean flag to specify whether Azure Disk Encryption is permitted to retrieve secrets from the vault and unwrap keys."
  type        = bool
  default     = true
}

variable "key_vault_enabled_for_template_deployment" {
  description = "Boolean flag to specify whether Azure Resource Manager is permitted to retrieve secrets from the key vault."
  type        = bool
  default     = true
}

variable "key_vault_soft_delete_retention_days" {
  description = "The number of days that items should be retained for once soft-deleted. This value can be between 7 and 90 days."
  type        = number
  default     = 90
}

variable "key_vault_purge_protection_enabled" {
  description = "Is Purge Protection enabled for this Key Vault."
  type        = bool
  default     = false
}

# Log Analytics Workspace Configuration Variables
variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace. Must be unique within the resource group."
  type        = string
}

variable "log_analytics_sku" {
  description = "Specify the type of Log Analytics Workspace. Possible values are PerGB2018, CapacityReservation, and Free."
  type        = string
  default     = "PerGB2018"
}

variable "log_analytics_retention_in_days" {
  description = "The workspace data retention in days. Possible values range between 7 and 730."
  type        = number
  default     = 30
}

variable "log_analytics_daily_quota_gb" {
  description = "The workspace daily quota in GB. Defaults to -1 (unlimited). Must be between 0.023 and 10000."
  type        = number
  default     = -1
}

variable "log_analytics_internet_ingestion_enabled" {
  description = "Should the Log Analytics Workspace support ingestion over the Public Internet?"
  type        = bool
  default     = true
}

variable "log_analytics_internet_query_enabled" {
  description = "Should the Log Analytics Workspace support querying over the Public Internet?"
  type        = bool
  default     = true
}

variable "log_analytics_cmk_for_query_forced" {
  description = "Is Customer Managed Key Encryption enabled for queries on this workspace?"
  type        = bool
  default     = false
}
