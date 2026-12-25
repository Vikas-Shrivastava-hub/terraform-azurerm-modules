mock_provider "azurerm" {
  
}
run "test_pip" {
  command = apply
}
variables {
  pip = {
    pip1 = {
        name = "pip"
        rg_name = "test-rg"
        allocation_method = "Static"
        
    }
  }
}