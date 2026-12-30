variable "app" {
  type = map(object({
    name    = string
    rg_name = string
    subnet_key = string
    backend_address_pool = list(object({
      name         = string
      fqdns        = optional(list(string))
      ip_addresses = optional(list(string))
    }))
    frontend_ip_configuration = list(object({
      name                          = string
      public_ip_key                 = optional(string)
      private_ip_address            = optional(string)
      private_ip_address_allocation = optional(string)
    }))
    frontend_port = list(object({
      name = string
      port = number
    }))
    gateway_ip_configuration = list(object({
      name       = string
    }))
    sku = object({
      name = string
      tier = string
    })
    backend_http_settings = list(object({
      cookie_based_affinity = string
      name                  = string
      port                  = number
      protocol              = string
      affinity_cookie_name  = optional(string)
      connection_draining = optional(object({
        enabled           = bool
        drain_timeout_sec = number
      }))
      request_timeout = number
      probe_name      = optional(string)
    }))
    http_listener = list(object({
      name                           = string
      frontend_ip_configuration_name = string
      frontend_port_name             = string
      protocol                       = string
      host_name                      = optional(string)
      host_names                     = optional(list(string))
      require_sni                    = optional(bool)
      ssl_certificate_name           = optional(string)

    }))
    request_routing_rule = list(object({
      name                      = string
      rule_type                 = string
      http_listener_name        = string
      backend_address_pool_name = optional(string)
      backend_http_setting_name = optional(string)
      priority                  = number
    }))
    probe = optional(list(object({
      name                = string
      protocol            = string
      interval            = number
      timeout             = number
      unhealthy_threshold = number
    })))
  }))
}
variable "subnet_id" {
  type = map(string)
}
variable "public_ip_id" {
  type    = map(string)
  default = null
}
