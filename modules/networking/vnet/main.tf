resource "azurerm_virtual_network" "vnet" {
  name                = var.name
  resource_group_name = var.rg_name
  location            = var.location
  address_space       = [var.address_range]
}

resource "azurerm_subnet" "subnets" {
  name                 = "subnet1"
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [cidrsubnet(var.address_range,8,6)]
}

resource "azurerm_network_security_group" "nsg" {
  name                = "abcdsecuritygroup"
  location            = var.location
  resource_group_name = var.rg_name
  
  dynamic security_rule {
    for_each = var.nsg-rules
    
    content {
    name                       = security_rule.key
    priority                   = security_rule.value.priority
    direction                  = security_rule.value.direction
    access                     = security_rule.value.access
    protocol                   = security_rule.value.protocol
    source_port_range          = security_rule.value.source_port_range
    destination_port_range     = security_rule.value.destination_port_range
    source_address_prefix      = security_rule.value.source_address_prefix
    destination_address_prefix = security_rule.value.destination_address_prefix
    }
    
  }
}

resource "azurerm_subnet_network_security_group_association" "nsgattchtosubnet" {
  subnet_id                 = azurerm_subnet.subnets.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}