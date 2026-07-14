resource "azurerm_resource_group" "myrg" {
  name = var.RG_name
  location = var.RG_location
}

locals {
  prefix = "mahi"
  short_rg_name = azurerm_resource_group.myrg.name
  short_rg_location = azurerm_resource_group.myrg.location
  short_vnet_name = azurerm_virtual_network.myvnet.name

}
resource "azurerm_virtual_network" "myvnet" {
  name = join("-",[local.prefix,var.vnet_name])
  location = local.short_rg_location
  resource_group_name = local.short_rg_name
  address_space = var.vnet_address_space
}
resource "azurerm_subnet" "subnet1" {
  name =  join("-",[local.prefix,var.subnet1])
  resource_group_name = local.short_rg_name
virtual_network_name = local.short_vnet_name
 address_prefixes =  var.address_prefixes
}