variable "location" {
  default = "Central India"
}

variable "resource_group_name" {
  default = "rg-prod"
}

variable "virtual_network_name" {
  default = "prod-vnet"
}

variable "address_space" {
  default = ["10.143.0.0/16"]
}

variable "subnets" {
  type = map(object({
    subnet_address_prefixes = list(string)
  }))
}

variable "vms" {
  type = map(object({
    vm_size            = string
    subnet_name        = string
    public_ip_required = bool
    private_ip         = string
  }))
}