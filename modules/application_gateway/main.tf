resource "azurerm_application_gateway" "app" {
  for_each            = var.app
  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = data.azurerm_resource_group.rg[each.key].location
  dynamic "backend_address_pool" {
    for_each = each.value.backend_address_pool
    content {
      name         = backend_address_pool.value.name
      fqdns        = lookup(backend_address_pool.value, "fqdns", null)
      ip_addresses = lookup(backend_address_pool.value, "ip_addresses", null)
    }
  }
  dynamic "frontend_ip_configuration" {
    for_each = each.value.frontend_ip_configuration
    content {
      name                          = frontend_ip_configuration.value.name
      subnet_id                     = frontend_ip_configuration.value.public_ip_key == null ? var.subnet_id[each.value.subnet_key] : null
      public_ip_address_id          = var.public_ip_id != null ? var.public_ip_id[frontend_ip_configuration.value.public_ip_key] : null
      private_ip_address            = lookup(frontend_ip_configuration.value, "private_ip_address", null)
      private_ip_address_allocation = lookup(frontend_ip_configuration.value, "private_ip_address_allocation", null)

    }
  }
  dynamic "frontend_port" {
    for_each = each.value.frontend_port
    content {
      name = frontend_port.value.name
      port = frontend_port.value.port
    }
  }
  dynamic "gateway_ip_configuration" {
    for_each = each.value.gateway_ip_configuration
    content {
      name      = gateway_ip_configuration.value.name
      subnet_id = var.subnet_id[each.value.subnet_key]

    }
  }
  sku {
    name = each.value.sku.name
    tier = each.value.sku.tier
  }
  dynamic "backend_http_settings" {
    for_each = each.value.backend_http_settings
    content {
      cookie_based_affinity = backend_http_settings.value.cookie_based_affinity
      name                  = backend_http_settings.value.name
      port                  = backend_http_settings.value.port
      protocol              = backend_http_settings.value.protocol
      affinity_cookie_name  = lookup(backend_http_settings.value, "affinity_cookie_name", null)
      dynamic "connection_draining" {
        for_each = backend_http_settings.value.connection_draining != null ? [backend_http_settings.value.connection_draining] : []
        content {
          enabled           = connection_draining.value.enabled
          drain_timeout_sec = connection_draining.value.drain_timeout_sec
        }
      }
      request_timeout = lookup(backend_http_settings.value, "request_timeout", null)
      probe_name      = lookup(backend_http_settings.value, "probe_name", null)
    }
  }
  dynamic "http_listener" {
    for_each = each.value.http_listener
    content {
      name                           = http_listener.value.name
      frontend_ip_configuration_name = http_listener.value.frontend_ip_configuration_name
      frontend_port_name             = http_listener.value.frontend_port_name
      protocol                       = http_listener.value.protocol
      host_names                     = lookup(http_listener.value, "host_names", null)
      host_name                      = lookup(http_listener.value, "host_name", null)
      require_sni                    = lookup(http_listener.value, "require_sni", null)
      ssl_certificate_name           = lookup(http_listener.value, "ssl_certificate_name", null)
    }
  }
  dynamic "request_routing_rule" {
    for_each = each.value.request_routing_rule != null ? each.value.request_routing_rule : []
    content {
      name                       = request_routing_rule.value.name
      rule_type                  = request_routing_rule.value.rule_type
      http_listener_name         = request_routing_rule.value.http_listener_name
      backend_address_pool_name  = lookup(request_routing_rule.value, "backend_address_pool_name", null)
      backend_http_settings_name = lookup(request_routing_rule.value, "backend_address_pool_name", null)
      priority                   = request_routing_rule.value.priority
    }
  }
  dynamic "probe" {
    for_each = each.value.probe != null ? each.value.probe : []
    content {
      name                = probe.value.name
      protocol            = probe.value.protocol
      interval            = probe.value.interval
      timeout             = probe.value.timeout
      unhealthy_threshold = probe.value.unhealthy_threshold
    }
  }

}

