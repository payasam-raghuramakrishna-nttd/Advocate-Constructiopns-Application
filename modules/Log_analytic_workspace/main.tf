resource "azurerm_log_analytics_workspace" "this" {
  name                       = var.log_analytics_workspace_name
  location                   = var.location
  resource_group_name        = var.resource_group_name
  sku                        = var.log_analytics_sku
  retention_in_days          = var.log_analytics_retention_in_days
  daily_quota_gb             = var.log_analytics_daily_quota_gb
  internet_ingestion_enabled = var.log_analytics_internet_ingestion_enabled
  internet_query_enabled     = var.log_analytics_internet_query_enabled
  cmk_for_query_forced       = var.log_analytics_cmk_for_query_forced

  tags = var.tags
}
