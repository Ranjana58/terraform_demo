data "azurerm_client_config" "current" {}

output "identity_used" {
  value = data.azurerm_client_config.current.client_id
}
