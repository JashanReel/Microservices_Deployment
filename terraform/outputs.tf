output "container_registry_login_server" {
  description = "Adresse du registre ACR"
  value       = azurerm_container_registry.acr.login_server
}

output "java_web_app_url" {
  description = "URL complète de l'application Java"
  value       = "https://${azurerm_linux_web_app.app.default_hostname}/proxy"
}

output "python_web_app_url" {
  description = "URL de l'API Python"
  value       = "https://${azurerm_linux_web_app.python_app.default_hostname}/api/message"
}