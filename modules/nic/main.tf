resource "azurerm_network_interface" "nic" {
  for_each            = var.nic
  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = data.azurerm_resource_group.rg[each.key].location
  dynamic "ip_configuration" {
    for_each = each.value.ip_configuration
    content {
      name                          = ip_configuration.value.name
      subnet_id                     = var.subnet_id[each.value.subnet_key]
      private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
      private_ip_address            = lookup(ip_configuration.value, "private_ip_address", null)
      public_ip_address_id          = var.pip_id != null ? var.pip_id[each.value.pip_key] : null
      primary                       = lookup(ip_configuration.value, "primary", null)
    }

  }
  dns_servers           = lookup(each.value, "dns_servers", null)
  ip_forwarding_enabled = lookup(each.value, "ip_forwarding_enabled", null)
}