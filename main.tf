resource "azurerm_private_endpoint" "pe" {
  for_each = var.private_endpoints

  name                = "${lower(var.environment)}-pe-${each.value.name}"
  location            = each.value.location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  subnet_id           = data.azurerm_subnet.subnet[each.key].id

  # Private Service Connection configuration
  private_service_connection {
    name                           = "${lower(var.environment)}-psc-${each.value.name}"
    private_connection_resource_id = each.value.private_connection_resource_id
    subresource_names               = each.value.subresource_names
    is_manual_connection            = each.value.is_manual_connection
    request_message                 = each.value.request_message
  }

  # Private DNS Zone Group configuration
  dynamic "private_dns_zone_group" {
    for_each = length(each.value.private_dns_zones) > 0 ? [1] : []

    content {
      name = "default"

      private_dns_zone_ids = [
        for zone_key in keys(each.value.private_dns_zones) :
        data.azurerm_private_dns_zone.dns["${each.key}/${zone_key}"].id
      ]
    }
  }

  tags = each.value.tags
}