output "elastic_sans" {
  description = "Map (same keys as var.elastic_sans) of the created azurerm_elastic_san resources."
  value       = azurerm_elastic_san.this
}

output "volume_groups" {
  description = "Map (same keys as var.volume_groups) of the created azurerm_elastic_san_volume_group resources."
  value       = azurerm_elastic_san_volume_group.this
}

output "names" {
  description = "Name of every resource created by this module call, per input map and key: the generated org-standard name, or with name_override = true the entry's own name."
  value = {
    elastic_sans  = local.elastic_sans_names
    volume_groups = local.volume_groups_names
  }

  precondition {
    condition     = length(distinct(values(local.elastic_sans_names))) == length(local.elastic_sans_names)
    error_message = "Several entries of var.elastic_sans resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(local.name_override_errors) == 0
    error_message = var.name_override ? "name_override = true takes every name as given, but these entries have none: ${join(", ", local.name_override_errors)}." : "name_override = false generates every name with terraform-azure-naming, but these entries set one: ${join(", ", local.name_override_errors)}. Remove it, or set name_override = true to use your own names."
  }
}
