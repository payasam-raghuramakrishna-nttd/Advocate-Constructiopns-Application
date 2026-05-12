resource_group_name = "nttd-prod-rg"
location            = "eastus"

# WAF Policy Configuration
waf_policy_name = "nttd-prod-waf-policy"
waf_enabled     = true
waf_mode        = "Prevention"
owasp_version   = "3.2"

# Application Gateway Configuration
app_gateway_name   = "nttd-prod-appgw"
gateway_subnet_id  = "/subscriptions/<subscription-id>/resourceGroups/nttd-prod-rg/providers/Microsoft.Network/virtualNetworks/<vnet-name>/subnets/<gateway-subnet-name>"
public_ip_name     = "nttd-prod-appgw-pip"
sku_name           = "WAF_v2"
sku_tier           = "WAF_v2"
sku_capacity       = 3
availability_zones = ["1", "2", "3"]
ssl_certificate_id = null

# App Service Plan Configuration
app_service_plan_name                    = "nttd-prod-appsp"
app_service_plan_os_type                 = "Windows"
app_service_plan_sku_name                = "S2"
app_service_plan_sku_capacity            = 2
app_service_plan_per_site_scaling_enabled = true

# Key Vault Configuration
key_vault_name                           = "nttd-prod-kv"
tenant_id                                = "<your-tenant-id>"
key_vault_sku_name                       = "premium"
key_vault_enabled_for_deployment         = true
key_vault_enabled_for_disk_encryption    = true
key_vault_enabled_for_template_deployment = true
key_vault_soft_delete_retention_days      = 90
key_vault_purge_protection_enabled       = true
# Log Analytics Workspace Configuration
log_analytics_workspace_name             = "nttd-prod-law"
log_analytics_sku                        = "PerGB2018"
log_analytics_retention_in_days          = 90
log_analytics_daily_quota_gb             = -1
log_analytics_internet_ingestion_enabled = true
log_analytics_internet_query_enabled     = true
log_analytics_cmk_for_query_forced       = false
tags = {
  environment = "prod"
  project     = "nttd-data"
}
