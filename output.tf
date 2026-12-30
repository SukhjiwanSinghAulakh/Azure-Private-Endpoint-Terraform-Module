
output "private_endpoint_ids" {
  description = "Private Endpoint resource IDs"

  value = {
    for key, pe in azurerm_private_endpoint.pe :
    key => pe.id
  }
}

output "private_endpoint_names" {
  description = "Private Endpoint names"

  value = {
    for key, pe in azurerm_private_endpoint.pe :
    key => pe.name
  }
}

output "private_endpoint_private_ips" {
  description = "Private Endpoint private IP addresses"

  value = {
    for key, pe in azurerm_private_endpoint.pe :
    key => pe.private_service_connection[0].private_ip_address
  }
}
