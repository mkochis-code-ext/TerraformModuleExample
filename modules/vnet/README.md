# VNet Module

Creates an Azure Virtual Network with optional subnets.

## Usage

```hcl
module "vnet" {
  source = "../../modules/vnet"

  name                = "vnet-my-app-prod"
  resource_group_name = module.resource_group.name
  location            = "eastus"
  address_space       = ["10.0.0.0/16"]

  subnets = [
    {
      name             = "snet-app"
      address_prefixes = ["10.0.1.0/24"]
    },
    {
      name             = "snet-data"
      address_prefixes = ["10.0.2.0/24"]
    }
  ]

  tags = {
    environment = "production"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | The name of the virtual network. | `string` | n/a | yes |
| resource_group_name | The name of the resource group. | `string` | n/a | yes |
| location | The Azure region. | `string` | n/a | yes |
| address_space | Address space(s) for the VNet. | `list(string)` | n/a | yes |
| dns_servers | Custom DNS server IPs. | `list(string)` | `[]` | no |
| subnets | List of subnet definitions. | `list(object(...))` | `[]` | no |
| tags | Tags to assign to resources. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| vnet_id | The ID of the virtual network. |
| vnet_name | The name of the virtual network. |
| vnet_address_space | The address space of the virtual network. |
| subnet_ids | A map of subnet names to their IDs. |
| subnet_address_prefixes | A map of subnet names to their address prefixes. |
