
# VIRTUAL NETWORK
resource "azurerm_virtual_network" "myVNET1" {
  name                = "mahiVNET21"
  location            = azurerm_resource_group.myrg2.location
  resource_group_name = azurerm_resource_group.myrg2.name
  address_space       = ["10.0.0.0/16"]
  #dns_servers         = ["10.0.0.4", "10.0.0.5"]#
} 

#PART OF VNET [SUBNETS]
resource "azurerm_subnet" "subnet1" {
  name                 = "subnet1"
  resource_group_name  = azurerm_resource_group.myrg2.name
  virtual_network_name = azurerm_virtual_network.myVNET1.name
  address_prefixes     = ["10.0.0.0/24"]
}
resource "azurerm_subnet" "subnet2" {
  name                 = "subnet2"
  resource_group_name  = azurerm_resource_group.myrg2.name
  virtual_network_name = azurerm_virtual_network.myVNET1.name
  address_prefixes     = ["10.0.1.0/24"]
}
resource "azurerm_network_security_group" "mynsg1" {
  name                = "mahiNSGT21"
  location            = azurerm_resource_group.myrg2.location
  resource_group_name = azurerm_resource_group.myrg2.name
  
security_rule {
    name                       = "AlloeRDP"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = "*"
   
   destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "subnet1assoc"{
     subnet_id                  =  azurerm_subnet.subnet1.id
     network_security_group_id  =  azurerm_network_security_group.mynsg1.id
}
#PUBLIC IPS


# VIRTUAL MACHINES
resource "azurerm_network_interface" "mynic01" {
  name                = "mahiVMT21nic01"
  location            = azurerm_resource_group.myrg2.location
  resource_group_name = azurerm_resource_group.myrg2.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet1.id
    private_ip_address_allocation = "Dynamic"
    
  }
}

