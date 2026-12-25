resource "azurerm_subnet" "subnet" {
  for_each             = var.subnet
  name                 = each.value.name
  resource_group_name  = each.value.rg_name
  address_prefixes     = each.value.address_prefixes
  virtual_network_name = each.value.vnet_name
  dynamic "delegation" {
    for_each = each.value.delegation != null ? each.value.delegation : []
    content {
      name = delegation.value.name
      service_delegation {
        name    = delegation.value.service_delegation.name
        actions = lookup(delegation.value.service_delegation, "action", null)
      }
    }
  }
  default_outbound_access_enabled   = lookup(each.value, "default_outbound_access_enabled", null)
  private_endpoint_network_policies = lookup(each.value, "private_endpoint_network_policies", null)
  dynamic "service_endpoint" {
    for_each = each.value.service_endpoint != null ? [each.value.service_endpoint] : []
    content {
      service = service_endpoint.value.service
    }
  }
  service_endpoint_policy_ids = var.service_endpoint_policy_ids != null ? [var.service_endpoint_policy_ids[each.value.service_endpoint_policy_key]] : []
}