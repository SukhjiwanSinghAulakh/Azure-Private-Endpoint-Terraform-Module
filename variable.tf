
variable "environment" {
  description = "Environment name such as dev, qa or prod"
  type        = string
}

variable "private_endpoints" {
  description = "Private Endpoint configurations"

  type = map(object({
    name                           = string
    resource_group_name            = string
    virtual_network_name           = string
    subnet_name                    = string
    subnet_resource_group_name     = string
    key_vault_name                 = optional(string)
    private_connection_resource_id = optional(string)
    subresource_names              = list(string)
    is_manual_connection           = bool

    private_dns_zones = map(object({
      name                = string
      resource_group_name = string
    }))

    tags = map(string)
  }))
}