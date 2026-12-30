
# Azure Private Endpoint Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Azure-Private%20Endpoint-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Status-Active-success" />
</p>

## Overview

This Terraform module creates and manages Azure Private Endpoints using reusable and configurable Terraform code.

Azure Private Endpoint provides private connectivity to Azure services through a private IP address from your Virtual Network subnet.

This module supports:

- Multiple Private Endpoints using `for_each`.
- Existing Azure Resource Group lookup.
- Existing Virtual Network Subnet lookup.
- Existing Azure Key Vault lookup.
- Generic Azure Private Link resource connection.
- Configurable subresource names.
- Manual and automatic connection configuration.
- Private DNS Zone configuration inputs.
- Environment-based resource naming.
- Resource tagging.

## Repository Structure

```text
Azure-Private-Endpoint-Terraform-Module/
│
├── data.tf
├── local.tf
├── main.tf
├── variable.tf
├── output.tf
├── README.md
└── .gitignore
```

## Prerequisites

Before using this module, make sure you have:

- An active Azure subscription.
- Terraform installed.
- AzureRM Terraform Provider configured.
- Existing Azure Resource Group.
- Existing Virtual Network and Subnet.
- Target Azure service already created.
- Required permissions to create Private Endpoints.

## Features

| Feature | Description |
|---|---|
| Multiple Endpoints | Supports multiple endpoints using `for_each` |
| Resource Group | Reads existing Resource Groups |
| Subnet Lookup | Reads existing Virtual Network Subnets |
| Key Vault | Supports existing Key Vault lookup |
| Private Link | Supports Azure Private Link connections |
| Subresources | Configurable subresource names |
| Naming | Environment-based naming convention |
| Tags | Supports resource tags |

## Module Usage

Add the following module block to your environment's `main.tf`:

```hcl
module "private_endpoint" {
  source = "git::https://github.com/SukhjiwanSinghAulakh/Azure-Private-Endpoint-Terraform-Module.git"

  environment       = var.environment
  private_endpoints = var.private_endpoints
}
```

## Environment Configuration

### variable.tf

```hcl
variable "environment" {
  description = "Environment name such as dev, qa or prod"
  type        = string
}

variable "private_endpoints" {
  description = "Private Endpoint configurations"

  type = map(object({
    name                       = string
    resource_group_name        = string
    virtual_network_name       = string
    subnet_name                = string
    subnet_resource_group_name = string

    key_vault_name                 = optional(string)
    private_connection_resource_id = optional(string)

    subresource_names    = list(string)
    is_manual_connection = bool

    private_dns_zones = map(object({
      name                = string
      resource_group_name = string
    }))

    tags = map(string)
  }))
}
```

### terraform.tfvars

Example configuration for an existing Azure Key Vault:

```hcl
environment = "dev"

private_endpoints = {
  keyvault = {
    name                = "keyvault"
    resource_group_name = "dev-rg-india"

    virtual_network_name       = "dev-vnet-micro"
    subnet_name                = "dev-subnet-micro-keyvault"
    subnet_resource_group_name = "dev-rg-india"

    # Existing Key Vault name
    key_vault_name = "dev-kv-micro"

    # Key Vault Private Link subresource
    subresource_names = ["vault"]

    # Automatic connection approval
    is_manual_connection = false

    # Private DNS Zone configuration
    private_dns_zones = {
      keyvault = {
        name                = "privatelink.vaultcore.azure.net"
        resource_group_name = "dev-rg-india"
      }
    }

    tags = {
      Environment = "Dev"
      ManagedBy   = "Terraform"
      Project     = "Azure-Infrastructure"
    }
  }
}
```

For a generic Azure resource, use `private_connection_resource_id` instead of `key_vault_name`.

Example:

```hcl
private_connection_resource_id = "/subscriptions/<subscription-id>/resourceGroups/<resource-group>/providers/<provider>/<resource-type>/<resource-name>"
```

## Naming Convention

The module generates resource names using the following convention:

```text
<environment>-pe-<name>
```

Example:

```text
dev-pe-keyvault
```

Private Service Connection name:

```text
dev-psc-keyvault
```

## Outputs

| Output | Description |
|---|---|
| `private_endpoint_ids` | Private Endpoint resource IDs |
| `private_endpoint_names` | Private Endpoint resource names |
| `private_endpoint_private_ips` | Private Endpoint private IP addresses |

Access outputs using:

```hcl
module.private_endpoint.private_endpoint_ids
module.private_endpoint.private_endpoint_names
module.private_endpoint.private_ips
```

## Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Format Terraform files:

```bash
terraform fmt -recursive
```

Review execution plan:

```bash
terraform plan
```

Deploy infrastructure:

```bash
terraform apply
```

Destroy infrastructure:

```bash
terraform destroy
```

## Important Notes

- Resource Groups and Subnets must exist before deploying this module.
- The target Azure resource must exist before creating its Private Endpoint.
- For Key Vault, use the `vault` subresource.
- The Azure identity running Terraform must have the required permissions.
- Private DNS Zone configuration must be connected through a Private DNS Zone Group to enable automatic DNS record management.

## Author

**Sukhjiwan Singh**

GitHub: [SukhjiwanSinghAulakh](https://github.com/SukhjiwanSinghAulakh)

## License

This project is available for learning and infrastructure automation purposes.
