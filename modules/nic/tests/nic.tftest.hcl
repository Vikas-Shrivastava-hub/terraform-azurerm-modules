mock_provider "azurerm" {

}
run "test_nic" {
  command = apply
}
variables {
  nic = {
    nic1 = {
      name       = "test_nic"
      rg_name    = "test_rg"
      subnet_key = "subnet"
      pip_key    = "pip"
      ip_configuration = {
        ip_config = {
          name                          = "ip"
          private_ip_address_allocation = "Dynamic"
        }
      }
    }
  }
  subnet_id = {
        subnet = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualNetworks/vnet-test/subnets/subnet-test"
      }
}

