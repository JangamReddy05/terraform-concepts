resource "azurerm_resource_group" "myrg01" {
  name         = "mahirg13"
  location     =  "EastUS"
  lifecycle {
    prevent_destroy = true
  }
}
resource "azurerm_virtual_network" "myvnet1" {
    name              = "mahivnet11"
    location          = azurerm_resource_group.myrg01.location
  resource_group_name = azurerm_resource_group.myrg01.name
  address_space       = ["10.5.0.0/16"]

  lifecycle {
    prevent_destroy = true
  }
  depends_on = [ azurerm_resource_group.myrg01 ]


 
}