variable "rg_name" {
    type = string
}
variable "vnet_name" {
    type = string
}

variable "rg_location" {
    type = string  
}

variable "vnet_address_space" {
    type = string
}

variable "pubkeylocation" {
  type = string
}
variable "vmssname" {
  type = string
}

variable "skuforvmss" {
    type = string
  
}
variable "vmssuser" {
    type = string
  
}
variable "numofinstances" {
    type = number
  
}
variable "nsg-rules" {
    type = map(object({
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
    }))
  
}