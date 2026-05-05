output "function_url" {
  description = "The URL of the deployed Azure Function"
  value       = "https://${azurerm_linux_function_app.function.default_hostname}/api/HttpTrigger1"
}

output "storage_account_name" {
  description = "The name of the storage account"
  value       = azurerm_storage_account.storage.name
}