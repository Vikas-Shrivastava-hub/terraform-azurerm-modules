data "azurerm_resource_group" "rg" {
  for_each = var.nic
  name     = each.value.rg_name
}