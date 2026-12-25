variable "nsg_association" {
  type = map(object({
    nsg_key    = string
    subnet_key = string

  }))
}
variable "subnet_id" {

}
variable "nsg_id" {

}