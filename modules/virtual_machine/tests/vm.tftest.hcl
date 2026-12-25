mock_provider "azurerm" {
  mock_data "azurerm_key_vault" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.KeyVault/vaults/kv-test"
    }
  }

}
run "test_vm" {
  command = apply
}
variables {
  vm = {
    vm1 = {
      name           = "test-vm"
      rg_name        = "test-rg"
      kv_rg_name     = "kv-rg"
      key_vault_name = "keyvault"
      secret_name    = "secretname"
      nic_name       = "test-nic"
      vm_size        = "Standard_D2als_v6"
      storage_image_reference = {
        publisher = "Canonical"
        offer     = "ubuntu-24_04-lts"
        sku       = "server"
        version   = "latest"
      }
      storage_os_disk = {
        name              = "vm-nextops-prod-os-disk"
        caching           = "ReadWrite"
        create_option     = "FromImage"
        managed_disk_type = "Standard_LRS"
      }
      os_profile = {
        computer_name  = "vm-workload-prod"
        admin_username = "workloadvm1"
      }
      os_profile_linux_config = {
        disabled_password_authentication = false
      }
    }
  }
}
