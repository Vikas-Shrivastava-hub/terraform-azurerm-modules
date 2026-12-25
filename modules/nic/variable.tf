variable "nic" {
  type = map(object({
    name       = string
    rg_name    = string
    subnet_key = string
    pip_key    = optional(string)
    ip_configuration = map(object({
      name                          = string
      private_ip_address_allocation = string
      primary                       = optional(bool)
      private_ip_address            = optional(string)
    }))
    dns_servers           = optional(list(string))
    ip_forwarding_enabled = optional(bool)
  }))
}
variable "subnet_id" {
  type = map(string)

}
variable "pip_id" {
  type    = map(string)
  default = null
}
