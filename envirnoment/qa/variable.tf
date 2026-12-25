variable "rgs" {
  type    = map(any)
  default = {}
}
variable "strg" {
  type    = map(any)
  default = {}
}
variable "containers" {
  type    = map(any)
  default = {}
}
variable "vnets" {
  type    = map(any)
  default = {}
}
variable "subnets" {
  type    = map(any)
  default = {}
}
variable "public_ips" {
  type    = map(any)
  default = {}
}
variable "nics" {
  type    = map(any)
  default = {}
}
variable "nsgs" {
  type    = map(any)
  default = {}
}
variable "nic_nsg_associations" {
  type    = map(any)
  default = {}
}
variable "linux_vms" {
  type    = map(any)
  default = {}
}
variable "admin_password" {
  type      = string
  sensitive = true
  default   = null
}
