# Create Private Endpoint
resource "azurerm_private_endpoint" "pe" {

  for_each = var.private_endpoints

  name                = "${lower(var.environment)}-pe-${each.value.name}"
  location            = data.azurerm_resource_group.rg[each.key].location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  subnet_id = data.azurerm_subnet.subnet[each.key].id

  private_service_connection {

    name = "${lower(var.environment)}-psc-${each.value.name}"

    private_connection_resource_id = (
      each.value.key_vault_name != null
      ? data.azurerm_key_vault.kv[each.key].id
      : each.value.private_connection_resource_id
    )

    is_manual_connection = each.value.is_manual_connection

    subresource_names = each.value.subresource_names
  }

  tags = each.value.tags
}