resource "azurerm_subnet_network_security_group_association" "nsg_associate" {
  for_each                  = var.nsg_association
  network_security_group_id = var.nsg_id[each.value.nsg_key]
  subnet_id                 = var.subnet_id[each.value.subnet_key]
}