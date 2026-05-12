module "resource_group" {
  source              = "./modules/resource_group"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

module "waf_policy" {
  source              = "./modules/WAF_policy"
  waf_policy_name     = var.waf_policy_name
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  waf_enabled         = var.waf_enabled
  waf_mode            = var.waf_mode
  owasp_version       = var.owasp_version
  tags                = var.tags
}

module "app_gateway" {
  source              = "./modules/App_gateway"
  app_gateway_name    = var.app_gateway_name
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  gateway_subnet_id   = var.gateway_subnet_id
  public_ip_name      = var.public_ip_name
  sku_name            = var.sku_name
  sku_tier            = var.sku_tier
  sku_capacity        = var.sku_capacity
  availability_zones  = var.availability_zones
  ssl_certificate_id  = var.ssl_certificate_id
  owasp_version       = var.owasp_version
  tags                = var.tags

  depends_on = [module.resource_group]
}

module "app_service_plan" {
  source                   = "./modules/App_servicePlan"
  app_service_plan_name    = var.app_service_plan_name
  resource_group_name      = module.resource_group.resource_group_name
  location                 = var.location
  os_type                  = var.app_service_plan_os_type
  sku_name                 = var.app_service_plan_sku_name
  worker_count             = var.app_service_plan_sku_capacity
  per_site_scaling_enabled = var.app_service_plan_per_site_scaling_enabled
  tags                     = var.tags

  depends_on = [module.resource_group]
}

module "key_vault" {
  source                          = "./modules/KeyVault"
  key_vault_name                  = var.key_vault_name
  resource_group_name             = module.resource_group.resource_group_name
  location                        = var.location
  tenant_id                       = var.tenant_id
  sku_name                        = var.key_vault_sku_name
  enabled_for_deployment          = var.key_vault_enabled_for_deployment
  enabled_for_disk_encryption     = var.key_vault_enabled_for_disk_encryption
  enabled_for_template_deployment = var.key_vault_enabled_for_template_deployment
  soft_delete_retention_days      = var.key_vault_soft_delete_retention_days
  purge_protection_enabled        = var.key_vault_purge_protection_enabled
  tags                            = var.tags

  depends_on = [module.resource_group]
}

module "log_analytics_workspace" {
  source                              = "./modules/Log_analytic_workspace"
  log_analytics_workspace_name         = var.log_analytics_workspace_name
  resource_group_name                 = module.resource_group.resource_group_name
  location                            = var.location
  log_analytics_sku                   = var.log_analytics_sku
  log_analytics_retention_in_days     = var.log_analytics_retention_in_days
  log_analytics_daily_quota_gb        = var.log_analytics_daily_quota_gb
  log_analytics_internet_ingestion_enabled = var.log_analytics_internet_ingestion_enabled
  log_analytics_internet_query_enabled    = var.log_analytics_internet_query_enabled
  log_analytics_cmk_for_query_forced  = var.log_analytics_cmk_for_query_forced
  tags                                = var.tags

  depends_on = [module.resource_group]
}
