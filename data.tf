# Existing Resource Groups ਨੂੰ lookup ਕਰਨਾ
data "azurerm_resource_group" "rg" {
  for_each = var.private_endpoints

  name = each.value.resource_group_name
}

# Existing Subnets ਨੂੰ lookup ਕਰਨਾ
data "azurerm_subnet" "subnet" {
  for_each = var.private_endpoints

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.subnet_resource_group_name
}
data "azurerm_private_dns_zone" "dns" {
  for_each = local.dns_zone_links

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}