mock_provider "azurerm" {

}
run "test_nsg" {
  command = apply
}
variables {
  nsg_association = {
    nsg_association_1 = {
      nsg_key    = "nsg"
      subnet_key = "subnet"
    }
  }
  subnet_id = {
    subnet =  "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualNetworks/vnet-test/subnets/subnet-test"
  }
  nsg_id = {
    nsg =  "/subscriptions/12345678-1234-9876-4563-123456789012/resourceGroups/example-resource-group/providers/Microsoft.Network/networkSecurityGroups/networkSecurityGroupName"
  }
}
