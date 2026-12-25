variable "subnet" {
  type = map(object({
    name                         = string
    vnet_name                    = string
    rg_name                      = string
    address_prefixes             = list(string)
    service_endpoint_policy_key = optional(string)
    delegation = optional(list(object({
      name = string
      service_delegation = object({
        name   = string
        action = optional(string)
      })
    })))
    default_outbound_access_enabled   = optional(bool)
    private_endpoint_network_policies = optional(string)
    service_endpoint = optional(object({
      service = string
    }))


  }))
}
variable "service_endpoint_policy_ids" {
  default = null
}
