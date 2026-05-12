variable "app_gateway_name" {
  description = "Name of the Application Gateway."
  type        = string
}

variable "location" {
  description = "Azure location for the Application Gateway."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group where Application Gateway will be created."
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
  description = "The name of the SKU to use for the Application Gateway. Valid values: Standard_v2, WAF_v2, Standard, WAF."
  type        = string
  default     = "WAF_v2"
}

variable "sku_tier" {
  description = "The tier of the SKU to use for the Application Gateway. Valid values: Standard_v2, WAF_v2, Standard, WAF."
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
  description = "The ID of the SSL certificate to use for HTTPS listener. If not provided, HTTPS listener will not be configured."
  type        = string
  default     = null
}

variable "owasp_version" {
  description = "The version of the OWASP ModSecurity Core Rule Set to use with WAF. Valid values: 3.0, 3.1, 3.2."
  type        = string
  default     = "3.2"
}

variable "tags" {
  description = "Tags to assign to the Application Gateway."
  type        = map(string)
  default     = {}
}
