resource "Azure resource_group"
"rg" {
    name      = "my-resource-group"
    location  = "Central India"
}

resource "azurerm_virtual_network"
"vnet" {
    name                = "myvnet"
    address_space       =
["10.0.0.0/16"]
    location            =
azurerm_resource_group.rg.location
    resource_group_name =
azurerm_resource_group.rg.name
}             

