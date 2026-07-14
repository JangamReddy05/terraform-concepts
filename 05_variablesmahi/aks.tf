resource "azurerm_resource_group" "AKSRGMAHI" {
  name     = var.RG_name
  location = var.RG_location
}
resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  sku                 = var.acr_sku
  location            = azurerm_resource_group.AKSRGMAHI.location
  resource_group_name = azurerm_resource_group.AKSRGMAHI.name
  admin_enabled       = true
}
resource "azurerm_kubernetes_cluster" "aks" {
  name                =  var.aks_name
  location            =  azurerm_resource_group.AKSRGMAHI.location
  resource_group_name =  azurerm_resource_group.AKSRGMAHI.name
  dns_prefix          =  "mahiaks"
  default_node_pool {
      name                         =  "default"
       temporary_name_for_rotation = "tempnode"
      vm_size                       =  "Standard_B2s"
      node_count                    =  1
      auto_scaling_enabled          =  true
      max_count                     = 3
      min_count                     = 1
  }
  network_profile {
    network_plugin = "azure"
    network_plugin_mode = "overlay"
    pod_cidr = "10.10.0.0/16"
    network_policy = "calico"
    load_balancer_sku = "standard"
    service_cidr = "10.11.0.0/16"
    dns_service_ip = "10.11.0.10"
  }
  identity {
    type = "SystemAssigned"
    }
}
resource "azurerm_role_assignment" "aks2acr" {
  principal_id                     = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
  scope                            = azurerm_container_registry.acr.id
  role_definition_name = "AcrPull"
  skip_service_principal_aad_check = true
}
