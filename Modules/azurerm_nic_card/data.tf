data "azurerm_public_ip" "public_ip" {
  for_each = var.nics
  name                = each.value.pipnm
  resource_group_name = each.value.resource_group_name
}
data "azurerm_subnet" "subnet_data" {
  for_each = var.nics
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}
data "azurerm_network_security_group" "network_security" {
  for_each = var.nics
  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}
