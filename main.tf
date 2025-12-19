provider "azurerm" {
  features {
    
  }
}

module "resourcegroup" {
    source = "./modules/general/resourcegroup"
    location = var.rg_location
    name = var.rg_name
  
}

module "vnet" {
  source = "./modules/networking/vnet"
  location = var.rg_location
  address_range  = var.vnet_address_space
  name = var.vnet_name
  rg_name = module.resourcegroup.rg-name
  nsg-rules = var.nsg-rules
}

module "vmss" {
  source = "./modules/compute/vmss"
  sku = var.skuforvmss
  username = var.vmssuser
  subnet_id = module.vnet.subnet_id
  name = var.vmssname
  pubkey = "${path.module}/${var.pubkeylocation}"
  rg_name = var.rg_name
  numofinstances = var.numofinstances
  location = var.rg_location
  
}