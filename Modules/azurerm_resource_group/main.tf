# Create a resource group
resource "azurerm_resource_group" "Axion_resource" {
    for_each = var.rgs
  name     = each.value.name
  location = each.value.location
}