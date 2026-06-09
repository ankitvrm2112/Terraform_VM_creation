resource "azurerm_public_ip" "PIP" {
  count = var.public_ip_required ? 1 : 0

  #   for_each = var.public_ip_required ? { "pip" = true } : {}

  name                = "${var.nic_name}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name

  allocation_method = "Static"
  sku               = "Standard"
}

resource "azurerm_network_interface" "NIC" {
  name                = var.nic_name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.private_ip

    public_ip_address_id = var.public_ip_required ? azurerm_public_ip.PIP[0].id : null
  }
}

resource "azurerm_network_interface_security_group_association" "this" {
  network_interface_id      = azurerm_network_interface.NIC.id
  network_security_group_id = var.nsg_id
}

output "nic_id" {
  value = azurerm_network_interface.NIC.id
}