#variable syntax
  #variable "variable_name" {
        #type        = "type of the value"
        #description = "description for the variable"
        #default     = "default_value"
#}

variable "RG_name" {
    type = string
    description = "the name if the resource group"
    #default = "AKSRGMAHI"
  
}
variable "RG_location" {
    type = string
    description = "the location of the resource group"
    #default = "us west"
  }
  variable "acr_name" {
    type = string
  }
  variable "acr_sku" {
    type = string
  }
  variable "aks_name" {
    type = string
  }