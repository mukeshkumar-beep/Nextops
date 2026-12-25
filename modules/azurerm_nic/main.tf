data "azurerm_subnet" "subnet" {
  for_each = var.nics

  name                 = var.subnets[each.value.subnet_key].name
  virtual_network_name = var.subnets[each.value.subnet_key].virtual_network_name
  resource_group_name  = var.subnets[each.value.subnet_key].resource_group_name
}

resource "azurerm_network_interface" "nic" {
  for_each = var.nics

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = each.value.ip_configuration.name
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = each.value.ip_configuration.private_ip_address_allocation
  }
}