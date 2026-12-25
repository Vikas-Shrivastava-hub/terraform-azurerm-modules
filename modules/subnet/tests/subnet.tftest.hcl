mock_provider "azurerm" {
  
}
run "subnet_test" {
  command = apply
}
variables {
  subnet = {
    subnet1 = {
        name = "test-subnet"
        vnet_name = "test-vnet"
        rg_name = "test-rg"
        address_prefixes = ["10.0.1.0/24"]
        
    }
  }
}