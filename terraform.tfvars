subnets = {
  web-subnet = {
    subnet_address_prefixes = ["10.143.1.0/24"]
  }

  app-subnet = {
    subnet_address_prefixes = ["10.143.2.0/24"]
  }
}

vms = {
  webvm = {
    vm_size            = "Standard_D2s_v3"
    subnet_name        = "web-subnet"
    public_ip_required = true
    private_ip         = "10.143.1.10"
  }

  appvm = {
    vm_size            = "Standard_D2s_v3"
    subnet_name        = "app-subnet"
    public_ip_required = false
    private_ip         = "10.143.2.10"
  }
}