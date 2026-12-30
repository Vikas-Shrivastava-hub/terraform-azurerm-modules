mock_provider "azurerm" {

}
run "test_apw" {
  command = apply
}
variables {
  app = {
    app1 = {
      name    = "appgw-test"
      rg_name = "rg-test"
      subnet_key = "subnet1"

      backend_address_pool = [
        {
          name         = "backend-pool"
          ip_addresses = ["10.0.2.4", "10.0.2.5"]
        }
      ]

      frontend_ip_configuration = [
        {
          name          = "public-frontend"
          public_ip_key = "pip1"
        }
      ]

      frontend_port = [
        {
          name = "port-80"
          port = 80
        }
      ]

      gateway_ip_configuration = [{
        name       = "gateway-ip-config"
      }]

      sku = {
        name     = "Standard_v2"
        tier     = "Standard_v2"
      }

      backend_http_settings = [
        {
          name                  = "backend-http"
          cookie_based_affinity = "Disabled"
          port                  = 80
          protocol              = "Http"
          request_timeout       = 30
          probe_name            = "health-probe"

          connection_draining = {
            enabled           = true
            drain_timeout_sec = 30
          }
        }
      ]

      http_listener = [
        {
          name                           = "listener-http"
          frontend_ip_configuration_name = "public-frontend"
          frontend_port_name             = "port-80"
          protocol                       = "Http"
        }
      ]

      request_routing_rule = [
        {
          name                       = "routing-rule"
          rule_type                  = "Basic"
          http_listener_name         = "listener-http"
          backend_address_pool_name  = "backend-pool"
          backend_http_settings_name = "backend-http"
          priority                   = 100
        }
      ]

      probe = [
        {
          name                = "health-probe"
          protocol            = "Http"
          interval            = 30
          timeout             = 10
          unhealthy_threshold = 3
        }
      ]
    }
  }
  subnet_id = {
    subnet1 = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualNetworks/vnet-test/subnets/subnet-appgw"
  }

  public_ip_id = {
    pip1 = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/publicIPAddresses/pip-test"
  }
}
