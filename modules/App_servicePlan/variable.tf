variable "app_service_plan_name" {
  description = "Name of the App Service Plan."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group where the App Service Plan will be created."
  type        = string
}

variable "location" {
  description = "Azure location where the App Service Plan will be created."
  type        = string
}

variable "os_type" {
  description = "The O/S type for the App Service Plan. Possible values are 'Windows', 'Linux' and 'WindowsContainer'."
  type        = string
  default     = "Windows"
}

variable "sku_name" {
  description = "The SKU for the App Service Plan. Examples: B1, B2, B3, S1, S2, S3, P1V2, P2V2, P3V2, etc."
  type        = string
  default     = "B1"
}

variable "app_service_environment_id" {
  description = "The ID of the App Service Environment to create this Service Plan in."
  type        = string
  default     = null
}

variable "per_site_scaling_enabled" {
  description = "Should Per Site Scaling be enabled for this App Service Plan."
  type        = bool
  default     = false
}

variable "maximum_elastic_worker_count" {
  description = "The maximum number of total workers allowed for an Elastic premium App Service Plan."
  type        = number
  default     = null
}

variable "worker_count" {
  description = "The number of Workers to assign to the AppServicePlan."
  type        = number
  default     = 1
}

variable "tags" {
  description = "Tags to assign to the App Service Plan."
  type        = map(string)
  default     = {}
}
