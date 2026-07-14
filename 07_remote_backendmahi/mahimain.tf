#resource "type_of_the_resource" "code_block_name"{} #

#RESOURCE GROUP
resource "azurerm_resource_group" "myrg2" {
    name = "mahiRGT22"
    location = "eastus"
      tags = {
        "env" = "dev"
        "created by" = "mahi"
        "creation date" = "8/7/2026"
    }
}