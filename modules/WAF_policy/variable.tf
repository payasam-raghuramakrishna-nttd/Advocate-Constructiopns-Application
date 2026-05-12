variable "waf_policy_name" {
  description = "Name of the Web Application Firewall Policy."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group where WAF policy will be created."
  type        = string
}

variable "location" {
  description = "Azure location for the WAF policy."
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

variable "file_upload_limit_in_mb" {
  description = "The file upload limit in MB for the WAF policy."
  type        = number
  default     = 100
}

variable "max_request_body_size_in_kb" {
  description = "Maximum request body size in KB for the WAF policy."
  type        = number
  default     = 128
}

variable "owasp_version" {
  description = "OWASP rule set version."
  type        = string
  default     = "3.2"
}

variable "tags" {
  description = "Tags to assign to the WAF policy."
  type        = map(string)
  default     = {}
}
