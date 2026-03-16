# App Service Module

Creates an Azure App Service Plan and Web App (Linux or Windows).

## Usage

```hcl
module "app_service" {
  source = "../../modules/app-service"

  name                = "my-web-app"
  resource_group_name = module.resource_group.name
  location            = "eastus"
  os_type             = "Linux"
  sku_name            = "B1"

  application_stack = {
    node_version = "18-lts"
  }

  app_settings = {
    WEBSITE_NODE_DEFAULT_VERSION = "~18"
  }

  tags = {
    environment = "production"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | The name of the App Service. | `string` | n/a | yes |
| resource_group_name | The name of the resource group. | `string` | n/a | yes |
| location | The Azure region. | `string` | n/a | yes |
| os_type | OS type: `Linux` or `Windows`. | `string` | `"Linux"` | no |
| sku_name | SKU for the App Service Plan (e.g. F1, B1, S1, P1v2). | `string` | `"B1"` | no |
| https_only | Enforce HTTPS only. | `bool` | `true` | no |
| application_stack | Application stack configuration map. | `map(string)` | `null` | no |
| app_settings | App settings key-value pairs. | `map(string)` | `{}` | no |
| tags | Tags to assign to resources. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| service_plan_id | The ID of the App Service Plan. |
| service_plan_name | The name of the App Service Plan. |
| web_app_id | The ID of the Web App. |
| web_app_name | The name of the Web App. |
| default_hostname | The default hostname of the Web App. |
