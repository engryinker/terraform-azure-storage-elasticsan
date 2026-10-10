resource "azurerm_elastic_san" "this" {
  for_each = var.elastic_sans

  name                          = each.value.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  base_size_in_tib              = each.value.base_size_in_tib
  extended_size_in_tib          = each.value.extended_size_in_tib
  zones                         = each.value.zones
  public_network_access_enabled = each.value.public_network_access_enabled

  sku {
    name = each.value.sku_name
  }

  tags = coalesce(each.value.tags, var.tags)
}

resource "azurerm_elastic_san_volume_group" "this" {
  for_each = var.volume_groups

  name           = each.value.name
  elastic_san_id = azurerm_elastic_san.this[each.value.elastic_san_key].id
  protocol_type  = each.value.protocol_type
  encryption     = each.value.encryption

  dynamic "network_rule" {
    for_each = each.value.network_rule == null ? [] : [each.value.network_rule]
    content {
      subnet_id = network_rule.value.subnet_id
      action    = try(network_rule.value.action, null)
    }
  }
}
