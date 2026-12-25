mock_provider "azurerm" {

}
run "test_nsg" {
  command = apply
}
variables {
  nsg = {
    nsg1 = {
      name    = "test-nsg"
      rg_name = "test-rg"
      security_rule = {
        rule1 = {
          name                       = "asd"
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "*"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
      }
    }
  }
}
