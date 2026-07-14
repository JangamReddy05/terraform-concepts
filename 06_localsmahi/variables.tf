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
  variable "vnet_name" {
    type = string
  }
  variable "vnet_address_space" {
    type = list(string)
  }
  variable "address_prefixes" {
    type = list(string)
  }

  variable "subnet1" {
    type = string
  }