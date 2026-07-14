
# VIRTUAL NETWORK
resource "azurerm_virtual_network" "myVNET2" {
  name                = "mahiVNET22"
  location            = azurerm_resource_group.myrg2.location
  resource_group_name = azurerm_resource_group.myrg2.name
  address_space       = ["10.0.0.0/16"]
  #dns_servers         = ["10.0.0.4", "10.0.0.5"]#
} 

#PART OF VNET [SUBNETS]
resource "azurerm_subnet" "subnet01" {
  name                 = "subnet1"
  resource_group_name  = azurerm_resource_group.myrg2.name
  virtual_network_name = azurerm_virtual_network.myVNET2.name
  address_prefixes     = ["10.0.0.0/24"]
}
resource "azurerm_subnet" "subnet02" {
  name                 = "subnet2"
  resource_group_name  = azurerm_resource_group.myrg2.name
  virtual_network_name = azurerm_virtual_network.myVNET2.name
  address_prefixes     = ["10.0.1.0/24"]
}
