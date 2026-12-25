variable "pip" {
  type = map(object({
    name                    = string
    rg_name                 = string
    allocation_method       = string
    zones                   = optional(list(string))
    ddos_protection_mode    = optional(string)
    domain_name_label       = optional(string)
    domain_name_label_scope = optional(string)
    idle_timeout_in_minutes = optional(number)
  }))
}
variable "ddos_protection_plan_id" {
  default = null
  type    = map(string)
}
