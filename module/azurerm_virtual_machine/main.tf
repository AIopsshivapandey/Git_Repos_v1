## data block for nic
data "azurerm_network_interface" "nic-data" {
  for_each = var.vm-child-var
  name                = each.value.nic_name
  resource_group_name = each.value.vm_rg_name
}

resource "azurerm_linux_virtual_machine" "vm-nebula" {
  for_each = var.vm-child-var
  name                = each.value.vm_name
  resource_group_name = each.value.vm_rg_name
  location            = each.value.vm_location
  size                = each.value.vm_size
  admin_username      = each.value.vm_username
  admin_password      = each.value.vm_password
  network_interface_ids = [data.azurerm_network_interface.nic-data[each.key].id]

  os_disk {
    caching              = each.value.vm_caching
    storage_account_type = each.value.vm_sa_type
  }

  source_image_reference {
    publisher = each.value.vm_publisher
    offer     = each.value.vm_offer
    sku       = each.value.vm_sku 
    version   = each.value.vm_version
  }
}