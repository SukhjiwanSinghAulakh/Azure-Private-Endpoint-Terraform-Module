# Retrieve Existing Resource Group
data "azurerm_resource_group" "rg" {

  for_each = var.private_endpoints

  name = each.value.resource_group_name
}

# Retrieve Existing Key Vault
data "azurerm_key_vault" "kv" {

  for_each = {
    for key, value in var.private_endpoints : key => value
    if value.key_vault_name != null
  }

  name                = each.value.key_vault_name
  resource_group_name = each.value.resource_group_name
}

# Retrieve Existing Subnet
data "azurerm_subnet" "subnet" {

  for_each = var.private_endpoints

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.subnet_resource_group_name
}