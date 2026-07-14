resource "azurerm_resource_group" "count-rg" {
name = var.count-rg
location = var.count-location
}
resource "azurerm_virtual_network" "count-vnet" {
  name                  = var.count-vnet
  location              = azurerm_resource_group.count-rg.location
  resource_group_name   = azurerm_resource_group.count-rg.name
  address_space         = var.count-address_space
}
resource "azurerm_subnet" "subnet" {
  count                 = length(var.subnet-length)
  name                  = var.subnet-length[count.index]
  virtual_network_name  = azurerm_virtual_network.count-vnet.name
  resource_group_name   = azurerm_resource_group.count-rg.name
  address_prefixes      = ["10.0.${count.index}.0/24"]
}
resource "azurerm_network_interface" "nic" {
  count              = 3
  name = "${var.mynic}-${count.index}"
  location = azurerm_resource_group.count-rg.location
  resource_group_name = azurerm_resource_group.count-rg.name
  ip_configuration {
    name = "ip-config1"
    subnet_id = azurerm_subnet.subnet[count.index].id
    private_ip_address_allocation = "Dynamic"
}
}
resource "azurerm_linux_virtual_machine" "myvm" {
  count               = 3
  name                = "myvm-${count.index}"
  location            = azurerm_resource_group.count-rg.location
  resource_group_name = azurerm_resource_group.count-rg.name
  size = "Standard_B2s"
  admin_username      = "suman123"

  network_interface_ids = [
    azurerm_network_interface.nic[count.index].id
  ]

  admin_ssh_key {
    username   = "suman123"
    public_key = file("C:/Users/suman/terraform/SSHKEYS/10072026/rsa-key.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  disable_password_authentication = true
}