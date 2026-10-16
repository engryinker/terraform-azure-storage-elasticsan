# terraform-azure-storage-elasticsan

Org-standard Terraform wrapper for **Azure Elastic SAN**.

⚠️ **No AVM module exists for this resource** as of this writing. This wraps the native `azurerm_elastic_san` / `azurerm_elastic_san_volume_group` resources directly, following the same conventions as the rest of this org's module set. Swap it for an AVM module if/when Microsoft publishes one.

Deploys into an existing resource group -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags).

## Usage

```hcl
module "elasticsan" {
  source = "git::https://github.com/engryinker/terraform-azure-storage-elasticsan.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location             = azurerm_resource_group.this.location
  tags                 = module.tags.tags

  elastic_sans = {
    main = {
      name             = "san-prod-eus"
      base_size_in_tib = 10
      sku_name         = "Premium_LRS"
    }
  }

  volume_groups = {
    vg1 = {
      name            = "vg-app1"
      elastic_san_key = "main"
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal (zero-instance) example.

## Inputs

### `elastic_sans`

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | |
| `base_size_in_tib` | `number` | yes | |
| `extended_size_in_tib` | `number` | no | |
| `sku_name` | `string` | yes | e.g. `"Premium_LRS"`, `"Premium_ZRS"`. |
| `zones` | `list(string)` | no | |
| `public_network_access_enabled` | `bool` | no | |
| `tags` | `map(string)` | no | |

### `volume_groups`

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | |
| `elastic_san_key` | `string` | yes | Must reference a key in `var.elastic_sans`. |
| `protocol_type` | `string` | no | Default `"iSCSI"`. |
| `encryption` | `string` | no | |
| `network_rule` | `any` | no | `{ subnet_id, action }` |

## Outputs

- `elastic_sans` -- map of created `azurerm_elastic_san` resources.
- `volume_groups` -- map of created `azurerm_elastic_san_volume_group` resources.
