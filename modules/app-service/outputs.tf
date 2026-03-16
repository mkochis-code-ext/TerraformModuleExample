output "service_plan_id" {
  description = "The ID of the App Service Plan."
  value       = azurerm_service_plan.this.id
}

output "service_plan_name" {
  description = "The name of the App Service Plan."
  value       = azurerm_service_plan.this.name
}

output "web_app_id" {
  description = "The ID of the Web App."
  value       = var.os_type == "Linux" ? try(azurerm_linux_web_app.this[0].id, null) : try(azurerm_windows_web_app.this[0].id, null)
}

output "web_app_name" {
  description = "The name of the Web App."
  value       = var.os_type == "Linux" ? try(azurerm_linux_web_app.this[0].name, null) : try(azurerm_windows_web_app.this[0].name, null)
}

output "default_hostname" {
  description = "The default hostname of the Web App."
  value       = var.os_type == "Linux" ? try(azurerm_linux_web_app.this[0].default_hostname, null) : try(azurerm_windows_web_app.this[0].default_hostname, null)
}
