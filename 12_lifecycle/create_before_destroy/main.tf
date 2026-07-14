resource "azurerm_resource_group" "myrg01" {
  name         = var.rgname
  location     =  var.location
  
  lifecycle {
    create_before_destroy  = true
  }
}
resource "azurerm_virtual_network" "myvnet1" {
    name              = "mahivnet21"
    location          = azurerm_resource_group.myrg01.location
  resource_group_name = azurerm_resource_group.myrg01.name
  address_space       = ["${var.vnet_cidr_prefix}"]
  depends_on          = [azurerm_resource_group.myrg01]
  
  lifecycle {
    create_before_destroy  = true
  }
}