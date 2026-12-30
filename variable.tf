
variable "environment" {
  description = "Environment name such as dev, qa or prod"
  type        = string
}

variable "private_endpoints" {
  description = "Private Endpoint configurations"

  type = map(object({

    name                         = string
    resource_group_name          = string

    virtual_network_name         = string
    subnet_name                  = string
    subnet_resource_group_name   = string

    private_connection_resource_id = string

    subresource_names = list(string)

    is_manual_connection = optional(bool, false)
    request_message      = optional(string, null)

    private_dns_zones = optional(map(object({
      name                = string
      resource_group_name = string
    })), {})

    tags = optional(map(string), {})
  }))
}
