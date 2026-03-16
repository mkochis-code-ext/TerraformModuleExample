# TerraformModuleExample

A repo demonstrating a Git repo hosting re-usable Terraform modules for Azure infrastructure.

## Modules

| Module | Description |
|--------|-------------|
| [modules/resource-group](./modules/resource-group) | Creates an Azure Resource Group |
| [modules/app-service](./modules/app-service) | Creates an Azure App Service Plan and Web App (Linux or Windows) |
| [modules/vnet](./modules/vnet) | Creates an Azure Virtual Network with optional subnets |

## Versioning

The repository uses a single [`VERSION`](./VERSION) file at the root to track the current module collection version using [Semantic Versioning](https://semver.org/) (`MAJOR.MINOR.PATCH`).

- Bump the **PATCH** version for backward-compatible bug fixes.
- Bump the **MINOR** version for backward-compatible new features.
- Bump the **MAJOR** version for breaking changes.

The CD pipeline automatically creates a Git tag (e.g. `v1.0.0`) on the `main` branch whenever the `VERSION` file changes.

## CI/CD Pipelines

### CI — Terraform Validation (`.github/workflows/ci.yml`)

Triggered on every pull request targeting `main`. It:

1. **Checks the VERSION bump** — fails if `VERSION` is not incremented relative to `main`.
2. **Validates each module** — runs `terraform fmt -check`, `terraform init -backend=false`, and `terraform validate` for every module in the matrix.

### CD — Tag Release (`.github/workflows/cd.yml`)

Triggered on every push to `main` that changes the `VERSION` file. It:

1. Reads the new version from `VERSION`.
2. Creates and pushes a Git tag (e.g. `v1.2.3`) so consumers can reference a specific module version.

## Branch Protection (required manual step)

To prevent direct commits to `main`, configure the following **Branch Protection Rule** in  
**Settings → Branches → Add branch protection rule**:

| Setting | Value |
|---------|-------|
| Branch name pattern | `main` |
| Require a pull request before merging | ✅ enabled |
| Require approvals | ✅ enabled (minimum 1) |
| Require status checks to pass before merging | ✅ enabled |
| Required status checks | `Check VERSION bump`, `Terraform Validate (modules/resource-group)`, `Terraform Validate (modules/app-service)`, `Terraform Validate (modules/vnet)` |
| Do not allow bypassing the above settings | ✅ enabled |

## Usage Example

```hcl
module "rg" {
  source = "git::https://github.com/<org>/TerraformModuleExample.git//modules/resource-group?ref=v1.0.0"

  name     = "rg-my-app-prod"
  location = "eastus"
  tags     = { environment = "production" }
}

module "vnet" {
  source = "git::https://github.com/<org>/TerraformModuleExample.git//modules/vnet?ref=v1.0.0"

  name                = "vnet-my-app-prod"
  resource_group_name = module.rg.name
  location            = "eastus"
  address_space       = ["10.0.0.0/16"]
  subnets = [
    { name = "snet-app", address_prefixes = ["10.0.1.0/24"] }
  ]
}

module "app_service" {
  source = "git::https://github.com/<org>/TerraformModuleExample.git//modules/app-service?ref=v1.0.0"

  name                = "my-web-app"
  resource_group_name = module.rg.name
  location            = "eastus"
  sku_name            = "B1"
}
```
