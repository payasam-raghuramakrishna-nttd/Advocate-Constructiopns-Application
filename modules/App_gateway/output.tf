output "application_gateway_id" {
  description = "The ID of the Application Gateway."
  value       = azurerm_application_gateway.this.id
}

output "application_gateway_name" {
  description = "The name of the Application Gateway."
  value       = azurerm_application_gateway.this.name
}

output "public_ip_address" {
  description = "The public IP address of the Application Gateway."
  value       = azurerm_public_ip.appgw.ip_address
}

output "public_ip_id" {
  description = "The ID of the public IP address."
  value       = azurerm_public_ip.appgw.id
}

output "backend_address_pool_id" {
  description = "The ID of the backend address pool."
  value       = [for pool in azurerm_application_gateway.this.backend_address_pool : pool.id]
}
