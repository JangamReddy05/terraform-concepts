#data "type_of_the_source" "code_block_name" {

#   attribute1 = value1
#  attribute2 = value2
#}

data "azurerm_resource_group" "myexistingrg" {
  name = "mahirs1"
}
data "azurerm_virtual_network" "myexistingvnet" {
  name = "mahirsvn"
  resource_group_name = data.azurerm_resource_group.myexistingrg.name
}
data "azurerm_subnet" "myexistingsubnet" {
  name = "default"
  resource_group_name = data.azurerm_resource_group.myexistingrg.name
  virtual_network_name = data.azurerm_virtual_network.myexistingvnet.name
}
resource "azurerm_subnet" "subnet01" {
  name = "subnet01"
  resource_group_name = data.azurerm_resource_group.myexistingrg.name
  virtual_network_name = data.azurerm_virtual_network.myexistingvnet.name
  address_prefixes = ["10.0.1.0/24"]
}
resource "azurerm_network_interface" "nic1" {
  name = "mahinic1"
  resource_group_name = data.azurerm_resource_group.myexistingrg.name
  location = data.azurerm_resource_group.myexistingrg.location

  ip_configuration {
      name = "ipconfig01"
      subnet_id = data.azurerm_subnet.myexistingsubnet.id
      private_ip_address_allocation = "Dynamic"
  }
}

