variable "vm_detail" {
  description = "The name of the virtual machine."
}

variable "nic_ids" {
  description = "The IDs of the network interfaces"
  type       = string
}
variable "nsg_id" {
  description = "The ID of the network security group"
}