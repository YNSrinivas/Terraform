variable "vm_name" {}
variable "location" {}
variable "resource_group_name" {}
variable "admin_password" {}
variable "vm_size" {}
variable "admin_username" {}
variable "zone" {
  default = null
}
variable "nic_id" {}
variable "enable_identity" {
  type    = bool
  default = false
}