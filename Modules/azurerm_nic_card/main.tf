resource "azurerm_network_interface" "example" {
  for_each = var.nics
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet_data[each.key].id
    public_ip_address_id          = data.azurerm_public_ip.public_ip[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_subnet_network_security_group_association" "nsg_association" {
  for_each = var.nics
  subnet_id = data.azurerm_subnet.subnet_data[each.key].id
  network_security_group_id = data.azurerm_network_security_group.network_security[each.key].id
}
