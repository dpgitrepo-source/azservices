rg_location = "CanadaCentral"
rg_name = "rg-resourcegroup"
vnet_address_space = "10.0.0.0/16"
vnet_name = "abcdvnet"
pubkeylocation = "passwd.pub"
numofinstances = 1
skuforvmss = "Standard_D2s_v3"
vmssuser = "adminuser"
vmssname = "abcdvmssss"
nsg-rules = {
 "allowssh" = {
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    }
    "allowrdp" = {
    priority                   = 111
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    }
}
