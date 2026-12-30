locals {
  dns_zone_links = {
    for item in flatten([
      for endpoint_key, endpoint in var.private_endpoints : [
        for zone_key, zone in endpoint.private_dns_zones : {
          key                   = "${endpoint_key}/${zone_key}"
          endpoint_key          = endpoint_key
          zone_key              = zone_key
          name                  = zone.name
          resource_group_name   = zone.resource_group_name
        }
      ]
    ]) : item.key => item
  }
}