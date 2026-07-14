resource "azurerm_resource_group" "myexistingrg" {
  name = "mahiimp1"
  location = "UK West"
  tags = {
  "env" = "dev"
  "created by" = "mahii"
  "creation date" = "9/7/2026" 
  }
}
resource "azurerm_virtual_network" "myexistingvnet" {
  name                = "mahiimpvnet1"
  resource_group_name = azurerm_resource_group.myexistingrg.name
  location            = azurerm_resource_group.myexistingrg.location
  address_space       = ["10.0.0.0/16"]
}
resource "azurerm_subnet" "subnet01" {
  name = "subnet1"
  resource_group_name = azurerm_resource_group.myexistingrg.name
  virtual_network_name = azurerm_virtual_network.myexistingvnet.name
  address_prefixes = ["10.0.0.0/24"]
}
resource "azurerm_subnet" "subnet02" {
  name = "subnet2"
  resource_group_name = azurerm_resource_group.myexistingrg.name
  virtual_network_name = azurerm_virtual_network.myexistingvnet.name
  address_prefixes = ["10.0.1.0/24"]
}