variable "key_vault_name" {
  description = "Name of the Key Vault. Must be globally unique, 3-24 characters, and contain only alphanumeric and hyphens."
  type        = string
}

variable "location" {
  description = "Azure location where the Key Vault will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group where the Key Vault will be created."
  type        = string
}

variable "sku_name" {
  description = "The Name of the SKU used for this Key Vault. Possible values are standard and premium."
  type        = string
  default     = "standard"
}

variable "tenant_id" {
  description = "The Azure Active Directory tenant ID that should be used for authenticating requests to the Key Vault."
  type        = string
}

variable "enabled_for_deployment" {
  description = "Boolean flag to specify whether Azure Virtual Machines are permitted to retrieve certificates stored as secrets from the key vault."
  type        = bool
  default     = true
}

variable "enabled_for_disk_encryption" {
  description = "Boolean flag to specify whether Azure Disk Encryption is permitted to retrieve secrets from the vault and unwrap keys."
  type        = bool
  default     = true
}

variable "enabled_for_template_deployment" {
  description = "Boolean flag to specify whether Azure Resource Manager is permitted to retrieve secrets from the key vault."
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "The number of days that items should be retained for once soft-deleted. This value can be between 7 and 90 days."
  type        = number
  default     = 90
}

variable "purge_protection_enabled" {
  description = "Is Purge Protection enabled for this Key Vault."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to assign to the Key Vault."
  type        = map(string)
  default     = {}
}
