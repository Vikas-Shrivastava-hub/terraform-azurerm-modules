mock_provider "azurerm" {
  
}
run "rg_test" {
  command = apply
}
variables {
  rg = {
    rg1 = {
        name = "rg-test"
        location = "centralindia"
    }
  }
}