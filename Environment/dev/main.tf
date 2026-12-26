module "resource_group" {
  source = "../../Modules/azurerm_resource_group"
  rgs    = var.var_rgs
}
module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_Virtual_Network"
  vnet       = var.var_vnets
}
module "subnets" {
  depends_on = [module.virtual_network]
  source     = "../../Modules/azurerm_Subnet"
  subnet     = var.var_subnets

}
module "NSG" {
  depends_on = [module.resource_group, module.subnets]
  source     = "../../Modules/azurerm_nsg"
  nsgs       = var.var_nsg

}
module "public-ip" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_public_ip"
  pips       = var.var_pips

}
module "nic" {
  depends_on = [module.resource_group, module.subnets, module.public-ip]
  source     = "../../Modules/azurerm_nic_card"
  nics       = var.var_nics

}
module "vms" {
  depends_on = [module.resource_group, module.subnets, module.nic, module.NSG]
  source     = "../../Modules/azurerm_virtual_machine"
  vms        = var.var_vms

}