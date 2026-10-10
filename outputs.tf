output "elastic_sans" {
  description = "Map (same keys as var.elastic_sans) of the created azurerm_elastic_san resources."
  value       = azurerm_elastic_san.this
}

output "volume_groups" {
  description = "Map (same keys as var.volume_groups) of the created azurerm_elastic_san_volume_group resources."
  value       = azurerm_elastic_san_volume_group.this
}
