resource "azurerm_virtual_network" "vnet" {
    resource_group_name = azurerm_resource_group.rg.name
    location = var.location
    name = var.VNET_name

    address_space = var.VNET_IP
  
}

resource "azurerm_subnet" "subnet1" {
  resource_group_name = var.resource_group
  name = var.Subnet_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = var.subnet_IP

  delegation {
    name = "Microsoft.Web.hostingEnvironments"
    service_delegation {
      name    = "Microsoft.Web/hostingEnvironments"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }

}