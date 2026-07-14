resource "azurerm_resource_group" "myrg" {
    for_each = var.resourcedetails


  name     = each.value.rg_name
  location = each.value.rg_location
}
resource "azurerm_virtual_network" "myvnet" {
  for_each = var.resourcedetails

  name                = each.value.vnet_name
  location            = azurerm_resource_group.myrg[each.key].location
  resource_group_name = azurerm_resource_group.myrg[each.key].name
  address_space       = each.value.address_space


  depends_on = [ azurerm_resource_group.myrg ]
}
resource "azurerm_subnet" "mysubnet" {
  for_each = var.resourcedetails

  name = each.value.subnet_name
 # address_prefixe = each.value.address_prefix
  virtual_network_name = azurerm_virtual_network.myvnet[each.key].name
  resource_group_name = azurerm_resource_group.myrg[each.key].name


  depends_on = [ azurerm_resource_group.myrg,azurerm_virtual_network.myvnet ]
}


resource "azurerm_network_interface" "myni" {
    for_each = var.resourcedetails

  name                = "mynic-01"
  location            = azurerm_resource_group.myrg2[each.key].location
  resource_group_name = azurerm_resource_group.myrg2[each.key].name

  ip_configuration {
    name                          = "my ip-config"
    subnet_id                     = azurerm_subnet.mysubnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    

    #depends_on =[azurerm_subnet.mysubnet]
  }

}
resource "azurerm_windows_virtual_machine" "myvm" {
  name                = each.value.vm_name
  resource_group_name = azurerm_resource_group.myrg2[each.key].name
  location            = azurerm_resource_group.myrg2[each.key].location
  size                = each.value.size
  #admin_username      = "adminuser"
  #admin_password      = "P@$$w0rd1234!"
  network_interface_ids = [azurerm_network_interface.mynic[each.key].id]

   os_disk {
    name = "${each.value.vm_name}-osdisk"
   # creation_option= "Fromimage"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
}
  # os_profile {
    computer_name = each.value.vm_name
    admin_username= "adminuser"
    admin_password= "password1234!"


}
#os_profile_linux_config {
    #disable_password_authentication = false
#}
#}