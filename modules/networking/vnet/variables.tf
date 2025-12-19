
variable "name" {
    type = string
  
}
variable "location" {
    type = string
}

variable "address_range" {
    type = string
}

variable "rg_name" {
  type = string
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