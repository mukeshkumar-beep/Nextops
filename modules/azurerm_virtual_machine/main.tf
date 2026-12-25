data "azurerm_network_interface" "nic" {
  for_each = var.linux_vms

  name                = var.nics[each.value.nic_key].name
  resource_group_name = var.nics[each.value.nic_key].resource_group_name
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.linux_vms

  name                            = each.value.name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = each.value.disable_password_authentication
  network_interface_ids           = [data.azurerm_network_interface.nic[each.key].id]
  custom_data                     = each.value.custom_data == null ? null : base64encode(each.value.custom_data)

  os_disk {
    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type
  }

  source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }
}