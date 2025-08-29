
variable "location" {
  type = string
  description = "Location of resource"
  default = "westeurope"
}

variable "resource_group" {
  type = string
  description = "Resource group name"
  default = "TestRG"
}

variable "VNET_name" {
  type = string
  description = "Virtual Network name"
  default = "VNET-test"
}

variable "VNET_IP" {
  type = list(string)
  description = "IP of virtual network"
  default = [ "10.0.0.0/16" ]
}

variable "Subnet_name" {
  type = string
  description = "Subnet name"
  default = "Subnet-test"
}

variable "subnet_IP" {
  type = list(string)
  description = "IP of subnet"
  default = [ "10.0.0.1/24" ]
}