resource "azurerm_resource_group" "myrg01" {
  name         = "mahirg001"
  location     =  "EastUS"
  
}
resource "azurerm_virtual_network" "myvnet1" {
    name              = "mahivnet211"
    location          = azurerm_resource_group.myrg01.location
  resource_group_name = azurerm_resource_group.myrg01.name
  address_space       = ["10.5.0.0/16"]
 
  
  lifecycle {
    ignore_changes = [ 
        tags,
        location
     ]
  }
}