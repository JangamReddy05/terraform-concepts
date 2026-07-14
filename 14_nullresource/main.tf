resource "azurerm_resource_group" "exam" {
  name     = "rg_null_resource"
  location = "Central US"
}
resource "azurerm_virtual_network" "exam" {
  name                = "vnet_demo"
  location            =  azurerm_resource_group.exam.location
  resource_group_name =  azurerm_resource_group.exam.name
  address_space       = ["10.10.0.0/16"]
}
resource "azurerm_subnet" "exam" {
  name                 = "subnet_demo"
  resource_group_name  = azurerm_resource_group.exam.name
  virtual_network_name = azurerm_virtual_network.exam.name
  address_prefixes = ["10.10.0.0/24"]
}
resource "azurerm_network_interface" "exam" {
  name                 = "nic_demo"
  location             = azurerm_resource_group.exam.location
  resource_group_name  = azurerm_resource_group.exam.name

  ip_configuration {
       name                   = "ipconfig_demo"
       subnet_id              = azurerm_subnet.exam.id
private_ip_address_allocation = "Dynamic"
 }
}
resource "azurerm_linux_virtual_machine" "main" {
  name                  = "mahinulldemovm01"
  location              = azurerm_resource_group.exam.location
  resource_group_name   = azurerm_resource_group.exam.name
  size                  = "Standard_D2s_v3"
  admin_username        = "adminuser"
  admin_password        = "password1234!"
  disable_password_authentication = false
  network_interface_ids = [azurerm_network_interface.exam.id]

  source_image_reference {
publisher = "Canonical"
offer = "0001-com-ubuntu-server-jammy"
sku = "22_04-lts"
version = "latest"
}
os_disk {
storage_account_type = "Standard_LRS"
caching = "ReadWrite"
}
}
#private dns zone
resource "azurerm_private_dns_zone" "exam" {
  name                = "private.demo.local"
  resource_group_name = azurerm_resource_group.exam.name
}

#links dns zone to virtual network
resource "azurerm_private_dns_zone_virtual_network_link" "exam" {
  name                      = "dns_link_demo"
  resource_group_name       = azurerm_resource_group.exam.name
  virtual_network_id        = azurerm_virtual_network.exam.id
  private_dns_zone_name     = azurerm_private_dns_zone.exam.name
}
#null resource to registry private ip in private dns zone
resource "null_resource" "register_vm_dns" {
  triggers = {
    vm_private_ip   = azurerm_network_interface.exam.private_ip_address
  }

  provisioner "local-exec" {
    command = "az network private-dns record-set a add-record --resource-group ${azurerm_resource_group.exam.name} --zone-name ${azurerm_private_dns_zone.exam.name} --record-set-name vm-demo --ipv4-address ${azurerm_network_interface.exam.private_ip_address}"
  }
  depends_on = [
  azurerm_linux_virtual_machine.main,
  azurerm_private_dns_zone.exam,
  azurerm_private_dns_zone_virtual_network_link.exam
]
}