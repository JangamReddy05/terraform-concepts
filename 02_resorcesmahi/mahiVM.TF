resource "azurerm_windows_virtual_machine" "mywinvm1" {
  name                = "mahiVMT21nic01"
  resource_group_name = azurerm_resource_group.myrg2.name
  location            = azurerm_resource_group.myrg2.location
  size                = "Standard_B1s"
  admin_username      = "adminuser"
  admin_password      = "P@$$w0rd1234!"
  network_interface_ids = [
    azurerm_network_interface.mynic01.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }
}