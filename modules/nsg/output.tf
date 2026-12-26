output "nsg_id" {
  value = {
    for key, value in azurerm_network_security_group.nsg : key => value.id
  }
}