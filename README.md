# terraform-azure-network-privateendpoint

Org-standard Terraform wrapper for: **private endpoints**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "network-privateendpoint" {
  source = "git::https://github.com/engryinker/terraform-azure-network-privateendpoint.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  private_endpoints = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `private_endpoints` (private endpoints)

Wraps [Azure/avm-res-network-privateendpoint/azurerm](https://registry.terraform.io/modules/Azure/avm-res-network-privateendpoint/azurerm/0.2.0) v0.2.0.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `network_interface_name` | `string` | yes |  |
| `subnet_resource_id` | `string` | yes |  |
| `application_security_group_association_ids` | `set(string)` | no |  |
| `lock` | `any` | no |  |
| `role_assignments` | `any` | no |  |
| `subresource_names` | `list(string)` | no |  |
| `private_connection_resource_id` | `string` | yes |  |
| `ip_configurations` | `any` | no |  |
| `private_dns_zone_group_name` | `string` | no |  |
| `private_dns_zone_resource_ids` | `list(string)` | no |  |
| `private_service_connection_name` | `string` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `private_endpoints` -- map (same keys as the input) of every output from each created private endpoints.
