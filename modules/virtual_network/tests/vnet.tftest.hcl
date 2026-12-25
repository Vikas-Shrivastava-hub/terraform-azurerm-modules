mock_provider "azurerm" {
  
}
run "vnet_test" {
  command = apply
}
variables {
  vnet = {
    vnet1 = {
        name = "vnet-test"
        rg_name = "rg-test"
        address_space = ["10.0.0.0/16"]
    }
  }
}