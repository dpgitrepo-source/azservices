variable "name" {
    type = string
    validation {
      condition = can(regex("^rg-",var.name))
      error_message = "resource group has to start with rg"
    }

}

variable "location" {
    type = string
    validation {
      condition = contains(["CanadaCentral","CanadaEast"],var.location)
      error_message = "rgs has to be created in CanadaCentral, CanadaEast"
    }
  
}