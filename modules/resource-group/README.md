# Resource Group Module

Creates an Azure Resource Group.

## Usage

```hcl
module "resource_group" {
  source = "../../modules/resource-group"

  name     = "rg-my-app-prod"
  location = "eastus"
  tags = {
    environment = "production"
    team        = "platform"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | The name of the resource group. | `string` | n/a | yes |
| location | The Azure region where the resource group will be created. | `string` | n/a | yes |
| tags | A map of tags to assign to the resource group. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | The ID of the resource group. |
| name | The name of the resource group. |
| location | The location of the resource group. |
