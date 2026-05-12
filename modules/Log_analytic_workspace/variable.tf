variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace. Must be unique within the resource group."
  type        = string
}

variable "location" {
  description = "Azure location where the Log Analytics Workspace will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group where the Log Analytics Workspace will be created."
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

  validation {
    condition     = var.log_analytics_retention_in_days >= 7 && var.log_analytics_retention_in_days <= 730
    error_message = "log_analytics_retention_in_days must be between 7 and 730 days."
  }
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
  description = "Is Customer Managed Key Encryption enabled for queries on this workspace? If True, queries are disallowed if a Customer Managed Key is not provided."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to assign to the Log Analytics Workspace."
  type        = map(string)
  default     = {}
}
