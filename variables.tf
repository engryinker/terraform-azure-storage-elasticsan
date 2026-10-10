variable "resource_group_name" {
  description = "Name of the existing resource group to deploy every resource in this module call into. This module does not create the resource group itself."
  type        = string
}

variable "location" {
  description = "Azure region for every resource created by this module call."
  type        = string
}

variable "tags" {
  description = "Default tags applied to every resource created by this module call (e.g. the output of terraform-azure-tags). Overridden per-resource by that resource's own `tags` attribute, if set."
  type        = map(string)
  default     = {}
}

variable "elastic_sans" {
  description = <<-EOT
    Map of Azure Elastic SAN resources to create, keyed by an arbitrary caller-chosen map key.

    NOTE: there is no published AVM module for Azure Elastic SAN as of this writing, so this wraps the
    native `azurerm_elastic_san` / `azurerm_elastic_san_volume_group` resources directly. Swap in an AVM
    module if/when Microsoft publishes one.
    https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/elastic_san
  EOT
  type = map(object({
    name                          = string
    base_size_in_tib              = number
    extended_size_in_tib          = optional(number, null)
    sku_name                      = string # e.g. "Premium_LRS", "Premium_ZRS"
    zones                         = optional(list(string), null)
    public_network_access_enabled = optional(bool, null)
    tags                          = optional(map(string))
  }))
  default = {}
}

variable "volume_groups" {
  description = <<-EOT
    Map of Elastic SAN volume groups to create, keyed by an arbitrary caller-chosen map key.
    `elastic_san_key` must reference a key in var.elastic_sans.
    https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/elastic_san_volume_group
  EOT
  type = map(object({
    name            = string
    elastic_san_key = string
    protocol_type   = optional(string, "iSCSI")
    encryption      = optional(string, null)
    network_rule    = optional(any, null)
  }))
  default = {}
}
